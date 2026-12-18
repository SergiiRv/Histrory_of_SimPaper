# Histrory_of_SimPaper
in this simulation the focal thermal heating and MMW heating is studied

the MMW heating is implemented with different scenarios

in the simulation there is a long period of adjustment and is good to wait 4 sec before seeing the baseline of activity
-----------------------------------------------------------------------------------------------------------------------------

in the ppt with aggregated results of simulations depiction of the ISI is actually a frequency of spiking !!!!!!!!!!!!!!!!!!

------------------------------------------------------------------------------------------------------------------------------
the data evaluation is taken is last second relative to first second of simulation ==> 
==> aver-Value-at_the_end/aver-Value-at_the_beggining

-----------------------------------------------------------------------------------------------------------------------------

in some only simulation the main file of processing is test-7-Transient_Temp_just_soma.hoc

test-7-Transient_Temp_just_soma_reform2.hoc - is the basic file to see the global effect of temperature increase and all is applied to the all neuron and its axonal tree (but to run this file is better to do it from another folder the_model but keep an eye on the time of stimulation), in this file if run from this folder should be given special attention to the s-Celsius implementation, especially zeroing it.
results folder: 'Normal thermal trace'

test-7-Transient_Temp_just_soma_reform_focal.hoc - is the file with the focal thermal change implementation via s-Celsius parameter. A different scenarios could be studied by inserting the parameter change in the beginning of the file.

----------------------------------------------------------------------------------------------
focal - no change in temperature
focal1 - axon8
focal2 - axon7-9
focal3 - axon7-9,22-30
focal4 - axon7-9,22-30,67-93

focal1MMW - axon8
focal2MMW - axon7-9
focal3MMW - axon7-9,22-30
focal4MMW - axon7-9,22-30,67-93

----------------------------------------------------------------------------------------------
In the storage of the simulation folders:

-  the_model_2 -   the thermal only effect, conductive heating (KIK(Ca), KNa/K-ATP, KCa-ATP )
(Variability of effect at variable parameters in a very beginning of simulation with steady increase of the temperature up to 10 C)

-  the_model -   the MMW effect, dynamic change of K (KIK(Ca), KNa/K-ATP, KCa-ATP )
(Variability of effect at variable parameters GKCa, Na/K-ATP, Ca-ATP during the temperature increase with steady increase of the temperature up to 10 C the_model 3 sec)

- the_model_3 -  the MMW effect, dynamic change of K (KIleak, KC, dT/dt, °C/sec)
(Variability of effect at variable parameters (ILeak,dCdt,dT)  during the temperature increase with steady increase of the temperature up to 10 C the model 3)
