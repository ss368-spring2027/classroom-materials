/*
Author: Mike Baker 
Created: 2025-02-01 | Date Updated: 2026-10-02  						            

Purpose: demonstrate omitted variable bias 

*/

*****************************************************************
* PRELIMINARIES
*****************************************************************
clear all
qui cap restore

* DIRECTORY SETUP - file paths for log and output files 
* main directory
global main "C:\Users\michael.baker\Documents\ss368\ss368-spring2027\classroom-materials"
cd "${main}"

global output  "${main}/output"
global logs    "${output}/logs"   

qui cap log close ovb
log using "${logs}/ovb.log", text replace name(ovb)

*-------------------------------
* OVB DEMO
*-------------------------------

use "https://raw.githubusercontent.com/ss368-spring2027/classroom-materials/main/data/jw_datasets/WAGE1.DTA", clear

* calculate the magnitude of OVB from excluding experience 

*** long regression 
reg lwage educ exper, r 
local beta1_long = _b[educ]
local beta2_long = _b[exper]

*** auxiliary regression - experience on education
reg exper educ, r 
local alpha1 = _b[educ]

* OVB 
local ovb = `beta2_long'*`alpha1'
local beta1_short_pred = `beta1_long' + `ovb'

di "OVB: `ovb'"
di "Predicted beta1_short: `beta1_short_pred'"

*** short regression with education only 
reg lwage educ, r

log close ovb 
clear all 
