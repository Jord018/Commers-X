package com.commercex;

import com.tngtech.archunit.junit.AnalyzeClasses;
import com.tngtech.archunit.junit.ArchTest;
import com.tngtech.archunit.lang.ArchRule;

import static com.tngtech.archunit.library.dependencies.SlicesRuleDefinition.slices;

@AnalyzeClasses(packages = "com.commercex")
class ArchitectureTest {

    // package-by-module: no cyclic dependencies between modules
    @ArchTest
    static final ArchRule modulesAreFreeOfCycles =
            slices().matching("com.commercex.(*)..").should().beFreeOfCycles();
}
