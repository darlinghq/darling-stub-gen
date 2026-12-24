/*
 This file is part of Darling.

 Copyright (C) 2026 Darling Team

 Darling is free software: you can redistribute it and/or modify
 it under the terms of the GNU General Public License as published by
 the Free Software Foundation, either version 3 of the License, or
 (at your option) any later version.

 Darling is distributed in the hope that it will be useful,
 but WITHOUT ANY WARRANTY; without even the implied warranty of
 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 GNU General Public License for more details.

 You should have received a copy of the GNU General Public License
 along with Darling.  If not, see <http://www.gnu.org/licenses/>.
*/

#import <XCTest/XCTest.h>
#import "DLLibraryParser.h"

@interface LibraryParserTest : XCTestCase

@end

@implementation LibraryParserTest

// The test bundle itself is the library: it uses XCTest and the Objective-C runtime.
- (void)testUndefinedSymbolsNameTheirLibrary {
    NSURL *url = [NSBundle bundleForClass:[self class]].executableURL;
    MKMemoryMap *memoryMap = [MKMemoryMap memoryMapWithContentsOfFile:url error:nil];
    MKMachOImage *image = [[MKMachOImage alloc] initWithName:nil flags:0 atAddress:0 inMapping:memoryMap error:nil];
    XCTAssertNotNil(image);
    
    DLLibraryParser *parser = [[DLLibraryParser alloc] initWithArguments:nil];
    [parser parseSymbolWithMachOImage:image];
    
    XCTAssertTrue([parser.undefinedSymbols containsObject:@"_OBJC_CLASS_$_XCTestCase (from XCTest)"], @"%@", parser.undefinedSymbols);
    XCTAssertTrue([parser.undefinedSymbols containsObject:@"_objc_msgSend (from libobjc.A.dylib)"], @"%@", parser.undefinedSymbols);
}

@end
