#
#    Copyright (C) 2026 University of Tsukuba
#
#    File:          /vivado/init-shell-project.tcl
#    Project:       cw305-shell
#    Author:        Takuya Kojima in University of Tsukuba (tkojima@lila.cs.tsukuba.ac.jp)
#    Created Date:  20-10-2026 20:55:17
#    Last Modified: 20-10-2026 21:06:15
#

# Vivado -source entry point.
source [file join [file dirname [file normalize [info script]]] create-shell-project.tcl]

set project_name "proj_shell"
set project_dir ""

set script_file [file tail [info script]]

# Help information for this script
proc print_help {} {
	variable script_file
	puts "\nDescription:"
	puts "This script creates a template Vivado project for CW305 Board."
	puts "Syntax:"
	puts "$script_file"
	puts "$script_file -tclargs \[--project-dir <path>\]"
	puts "$script_file -tclargs \[--project-name <name>\]"
	puts "$script_file -tclargs \[--help\]\n"
	puts "Usage:"
	puts "Name                   Description"
	puts "-------------------------------------------------------------------------"
	puts "\[--project-dir <path>\] Specify the directory where the project will be"
	puts "                         created. Default is the project name."
	puts "\[--project-name <name>\] Create project with the specified name. Default"
	puts "                          name is \"proj_shell\"."
	puts "\[--help\]               Print help information for this script"
	puts "-------------------------------------------------------------------------\n"
	exit 0
}

# arg parser
if { $::argc > 0 } {
	for {set i 0} {$i < $::argc} {incr i} {
		set option [string trim [lindex $::argv $i]]
		switch -regexp -- $option {
			"--project-dir"  { incr i; set project_dir [lindex $::argv $i] }
			"--project-name" { incr i; set project_name [lindex $::argv $i] }
			"--help"         { print_help }
			default {
				if { [regexp {^-} $option] } {
					puts "ERROR: Unknown option '$option' specified, please type '$script_file -tclargs --help' for usage info.\n"
					return 1
				}
			}
		}
	}
}

::cw305_shell::create_shell_project $project_name $project_dir
