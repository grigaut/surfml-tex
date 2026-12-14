## Associate Editor (Remarks to Author):

The authors propose a method to supplement a truncated QG surface layer model with an estimation of the truncation error. In general, I like the idea of reduced order models with an additional mechanism to supplement the missing dynamics. Combining this with observations via data assimilation is a natural step.

Overall, the authors are missing comparisons to their main competition in the space of estimating ocean surface currents. There are a wide variety of methods ranging from traditional DA with ocean general circulation models to more data-driven/physics hybrids, to newer approaches with AI/ML.

The authors leave out key historical context of the development of ocean data assimilation and its interaction with the altimeter community and observation-driven products generated closer to the satellite user community. I'd like to see the introduction give a broader context of the evolution of ocean DA and how the ocean DA and altimeter communities interacted over that history in order to provide the context of why a product driven by assimilating a single satellite measurement type (sea surface height) is still a valuable enterprise.

Overall, I'm curious why the authors choose QG. I assume the answer is cost, and a singular focus on the ocean surface - sea level and currents. However, the authors' chosen modeling approach also has deficiencies and breaks down away from very controlled settings. So further justification for the value of this approach could still really help the paper demonstrate its relevance today.

However, there are also other hybrid data-driven/physics products that have been around for years as well that hare not mentioned here in context either, and it would be useful to describe those as well - OSCAR (https://www.esr.org/data-products/oscar/), GlobCurrent (https://www.copernicus.eu/en/globcurrent), and BOSC (https://scixplorer.org/abs/2022osts.confE.225C/abstract?fromADS=true&ads_compat=1).

In terms of the method, the authors neglect some critical aspects of data assimilation - the prior is not simply a regularization, data assimilation is derived from Bayesian Inference and is inherently a cycled process, and the weak constraint formulation of 4D-Var is specifically designed to address model error. These points cannot be ignored and need to be incorporated into the approach if the authors wish to advance with the data assimilation claims.

Although the authors describe a DA approach, they ultimately freeze initial conditions and focus on using backpropagation to estimate model parameters to minimize truncation error in QG. I would call this more of a model error estimation study and remove the discussion of DA since it doesn't really seem like it belongs here. If the authors want to stay with DA terminology then I would recommend adding sections where you are jointly estimating state and model error.

The point of DA is that there is error in all of the inputs, and we derive a sound and robust methodology to come to mathematically valid solutions given those uncertainties. I think it would significantly add to the manuscript to take this next step.

I recommend three large advances for publication: (1) expand to a real-data scenario and compare to competing products, (2) implement a proper weak constraint 4D-Var, (3) include the background prior for IC uncertainty or remove the data assimilation terminology from the manuscript altogether and simply call it model parameter estimation.

## Specific comments:

The Plain Language Summary is a bit misleading:

"To fill the gaps, observations are integrated into numerical simulations that are usually performed using simplified models of ocean dynamics"

No I would say that observations are assimilated into some of the most sophisticated numerical models of the oceans that we have available.

"State-of-the-art reconstruction methods are built upon the reduced-gravity quasi-geostrophic model, which is a simplification of a more extensive framework, the multilayer quasi-geostrophic system. "

State of the art reconstruction methods are certainly not built on reduced gravity QG models. I'm not sure what applications the authors have in mind here. Leading reconstructions are built from primitive equation models that behave very much liked stacked shallow water equations models. QG is inadequate for strong mesoscale and smaller jets and eddies and is invalid in the Tropics towards the equatorial band.


**L 13-15: Abstract**

"Ocean surface reconstruction through variational assimilation (VA) of partial, satellite15 acquired observations is often performed using reduced-order models."

This is just not accurate. This is one method that is used, and not the leading one. Most ocean currents products used operationally and by operators at sea come from one of the leading global ocean forecasting systems, such as the U.S. Navy's GOFS built on HYCOM and NCODA DA, or the Mercator Ocean system. And retrospective analysis such as SODA, HYCOM, GLORYS typically provide historical ocean surface currents analyses.

The quasi-observational products that come from QG-DA are another class of products that need to be put in full context with the broader ecosystem of available ocean surface currents products. I'm not against it, but QG models in general are not the best fit for this application as resolutions increase or a global product is sought.

**L 28-30:**

"Validation is performed using two different reference datasets, a three-layer quasi-geostrophic double-gyre simulation and the eNATL60 simulation, both with observations retrieved by an OSSE along SWOT-like tracks. "

I would expect to see an example with real data to show that this approximation actually does capture the truncation error correction and that this can be verified against observational data.

**L 67-70:**

"In order to efficiently perform DA, observations are often assimilated into so-called reduced-order models (models that rely on simplified frameworks to emulate ocean system dynamics), although not exclusively (Mogensen & Balmaseda, 2012; Cooper & Haines, 1996)."

I think this is a bit backwards. DA came out of operational numerical weather prediction (NWP) and migrated to the ocean community through the use of full scale ocean general circulation models, e.g. from Tony Rosati at GFDL, Jim Carton from UMD, Keith Haines in the UK, Dave Behringer at NCEP, and others at NASA and NCAR. Assimilation using reduced order models is a special case of this larger effort.

**See citations below:**

John Derber and Anthony Rosati. A global oceanic data assimilation system. Journal of physical oceanography, 19(9):1333-1347, 1989.

Rosati, A., Gudgel, R., & Miyakoda, K. (1995). "Decadal Analysis Produced from an Ocean Data Assimilation System." Monthly Weather Review, 123(7), 2206-2228.

Carton, J.A., and EC Hackert, 1990: Data assimilation applied to the temperature and circulation in the tropical Atlantic, 1983-84. J. Phys. Oceanogr., 20, 1150-1165.

Carton, J. A., G. Chepurin, X. Cao, and B. Giese, 2000: A Simple Ocean Data Assimilation Analysis of the Global Upper Ocean 1950-95. Part I: Methodology. J. Phys. Oceanogr., 30, 294-309, https://doi.org/10.1175/1520-0485(2000)030<0294:ASODAA>2.0.CO;2.

Behringer, D. W., M. Ji, and A. Leetmaa, 1998: An Improved Coupled Model for ENSO Prediction and Implications for Ocean Initialization. Part I: The Ocean Data Assimilation System. Mon. Wea. Rev., 126, 1013-1021, https://doi.org/10.1175/1520-0493(1998)126<1013:AICMFE>2.0.CO;2.

Haines, K. (1991). "A Direct Method for Assimilating Sea Surface Height Data into Ocean Models with Adjustments to the Deep Circulation." Journal of Physical Oceanography, 21(6), 843-868.

Cooper, M., & Haines, K. (1996). "Altimetric Assimilation with Water Property Conservation." Journal of Geophysical Research: Oceans, 101(C1), 1059-1077.

Kimoto, M., Yoshikawa, I., & Ishii, M. (1997). "An Ocean Data Assimilation System for Climate Monitoring." Journal of the Meteorological Society of Japan, 75(1), 1-16.

Kamachi, M., & O'Brien, J. J. (1995). "Continuous Data Assimilation of Drifting Buoy Trajectory into an Equatorial Pacific Ocean Model." Journal of Marine Systems, 6(1-2), 159-178.


**L 85-86:**

"Although promising, these methods required many subsurface observations to infer reliable statistics thus preventing their application to the wide ocean."  
That may have been true in the late 1980s and early 1990s, but today we have 20+ years of Argo data, which give extensive coverage of the subsurface ocean, relative to that era. I would expect any method today to utilize these data at least for validation if not also for calibration and assimilation.


**L 90-91:**

"VA consists in performing successive iterations of a numerical model, from which reconstruction error is assessed. "  
It sounds like you're talking bout 4D-Var. If so, you should just say 4D-Var. If you are speaking more generally about variational DA then this description is not general and should be revised.


**L 101-103:**  
"With the recent launch of the Surface Water and Ocean Topography (SWOT) mission (Fu et al., 2024) has come the perspective of sea surface reconstruction with unprecedented resolution (Benkiran et al., 2026)."  
If your target is SWOT observations, then I'm skeptical that QG can resolve the strength of jet and eddy dynamics that SWOT captures. A 1.5-layer QG model is going to be limited in terms of (a) what regions it can apply to, and (b) what features it can resolve. Do you have a strategy for how you plan to expand this method to apply to all regions globally?

**L 129:**

"We first use a three-layer QG double gyre simulation as reference to monitor truncation-only error mitigation and discuss the relevancy of the parameterized field as a proxy for the sublayer stream function. "  
A QG model will struggle with rapid variations in bathymetry, so this is probably not the ideal reference outside of the deep ocean. It's a reasonable step to validate your chain of reasoning, however as a reader I'm a bit hesitant to follow that chain without a promise of payoff versus a more realistic reference. From a writing perspective, I'd lead with the validation against a full scale PE simulation and ideally 3D ocean reanalysis and then use the connection to QG3 as a step towards that within the text.

**L 135-136:**  
"In this section, we present a modified reduced-gravity QG model that aims at capturing the surface currents while taking into account the sub-surface dynamics"

What do you mean by surface currents here? 0.5m depth? 15m depth? This changes the modeling, observation, and DA approach and it would be helpful if you were more clear here.

**L 145:**

"layers of fluid with constant vertical properties"  
For clarity I would say: "layers of fluid, each with internally constant vertical properties"  
I also think "vertical properties" could be made more explicit - that's a bit vague.

**L 179:**

"non-linear" Change to: "nonlinear"


**L 222-223:**

I think the multi-arrow subscript is unnecessarily complicating the notation here. Something simple like "c" and "t", or "clin" and "trop", for baroclinic and barotropic would be more readable.

As you start discussing the baroclinic and barotropic modes here, I'm a bit unclear as to whether you intend to pursue a 1.5-layer type model with an abyss or a full column with bathymetry, since the barotropic mode is only resolved in the latter. It would help if this was made clearer in the beginning o the modeling section.

**L 249:**  
This looks like 4D-Var, but you don't say that here. There is extensive literature on 4D-Var, and the various ways to implement 4D-Var and I see none of that referenced here. You've not discussed how you've linearized the model, derived the adjoint, implemented the nonlinear optimization of Gauss-Newton (are you using incremental 4D-Var or another variant, are you applying PCG or another method for the inner loop?). This can't just be swept into equation (21) without implementation details.  
This is also written as strong-constraint 4D-Var, and yet your'e discussing model error estimation. So it would be natural to discuss the weak-constraint form and to include your model error estimation into the 4D-Var itself via the weak constraint model error term.

**L 252-253:**

The background term does more than regularize the optimization problem, it carries forward the prior from the previous DA cycle. Without a cycled system this is not data assimilation, you're simply applying the DA analysis update, which is only half of a single DA cycle.

**L 255-257:**

"Indeed, when performing data assimilation using multilayer QG models, it is often difficult to obtain a precise a priori estimation for the subsurface flow that can be used as a background term"  
This is one of the main objectives of data assimilation.


**L 257-259:**

"Since this term is solely there to ensure the well-posedness of the minimization problem, the background regularization can be replaced by any cost function that would enforce an a priori knowledge on the dynamics"  
This is false. This is not the sole reason for this term. The term is derived from the Gaussian approximation applied within Bayesian Inference. The prior is a required input for a valid Bayesian Inference, and it cannot be derived directly - in practice it typically requires a cycled process to estimate this with any accuracy or reliability.

**L 268:**

I'm not sure I understand what you mean by a linear combination of psi and 0.

**L 270-273:**

I'm not sure I understand the relevance of the Hurlburt (1986) example. Increasing the number of layers changes the number of resolved vertical modes. If you add bathymetry this automatically changes the flow. The implied applications are different.

**L 276-277:**

"Since the focus of this paper is to address the unknown sublayer dynamics, we restrict ourselves to estimating parameters that connect only to this variable in the optimization"  
I'd like more clarity in the phrasing. You've chosen QG dynamics, so the sublayer dynamics is not unknown. If you're saying that you want to calibrate the sublayer via surface observations, then I think it would be more clear to say that, and then indicate what parameters of the sublayer approximation you are calibrating based on the observed data.

**L 307:**

Unless I'm misreading equation (25) and (26), it looks like you've lost the background error covariance estimate and therefore fully broken from the Bayesian theory that DA is founded on. It looks to me like you're blurring the line between weak constraint and strong constraint 4D-Var, and I think it would serve you to gain clarity here and present the full weak constraint formulation so that the model error receives its own term and is not merged with the prior.

**L 311:**

"Replacing the usual background state related regularization by this physics-based formulation is inspired by physics-informed neural networks"  
You can't replace the background prior if you're working with a chaotic system. The initial state cannot be known exactly - this is inherent to the problem statement - and requires the prior to describe your uncertainty in that state.


**L 316-317:**

"It brings more flexibility in the optimization process and allows the model to stir away from the RG framework. "  
Again, this is the purpose of weak constraint 4D-Var.


**L 336-229:**

Based on your description of the implementation, it is unclear whether this is actually 4D-Var or rather an implementation more like Soviet et al. (2025) where the optimization is solved using ML machinery. However, Solvik et al showed that the Gauss-Newton method can be recovered or approximated based on the implementation approach. You would need to discuss your implementation here and how it either (a) fits in their framework, or (b) solves Guass-Newton directly and whether this agrees with conventional 4D-Var (or in your case specifically the weak constraint 4D-Var).

Solvik, K. et al. (2025). 4D-Var using hessian approximation and backpropagation applied to automatically differentiable numerical and machine learning models. Journal of Advances in Modeling Earth Systems, 17, e2024MS004608. https://doi.org/10.1029/2024MS004608

**L 347:**

"an[d] includes" Typo.

**L 353:**

" in performances only" Change to: " in performance only"

**L 368: Ligure 1:**

It would be useful if you put the effective longitude and latitude labels on the axes based on your Coriolis parameters and Rossby radius settings in the QG model.

**L 371:**

"model performances are evaluated" Change to: "model performance is evaluated"  
Please correct this throughout the manuscript.

**L 389:**

This is a pretty small domain compared to a typical ocean application. I would expect the entire domain to be analyzed. If the authors are running out of GPU memory then I'd suggest at least running the full domain tiled to show that the approach can be scaled to a realistic application.

**L 413:**

"Therefore, [the] cost"

**L 462: Figure 4:**

It would add to the utility of the figure to include error maps as well, versus the reference.


In general, I think too much time is spent on the QG3L comparison. You could keep the scope limited (i.e. the two small regions rather than full coverage of the domain) and simply move most of these results to the supplemental material, and instead focus the results primarily on the realistic OSSE. The QG3L results seem somewhat contrived anyway since you're estimating known dynamics from the same family. To me that is more of a code-check (i.e. make sure the code is working correctly) than a useful scientific result, though it is good validation of the method's implementation.

The manuscript would have significantly more impact and relevance if the authors added a final section using real data from SWOT and operational altimeters to show their method improves upon their own 1-layer QG estimate as well as the DUACS estimate and/or some other operational currents products in this region, which would require some validation against a reference truth like drifter paths. But this could be applied in the same Gulf Stream region.

It might also be worth mentioning GOFLOW, which claims to achieve highly accurate currents in this region as well.

Lenain, L., Srinivasan, K., Barkan, R. et al. An unprecedented view of ocean currents from geostationary satellites. Nat. Geosci. 19, 526-533 (2026). https://doi.org/10.1038/s41561-026-01943-0