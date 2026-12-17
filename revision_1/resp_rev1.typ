#set page(paper: "a4")
#set heading(numbering: none)
#set par(justify: true)
#show title: set align(center)

#show ref: it => { // Comment to activate bibliography
  if query(it.target).len() > 0 {
    it
  } else {
    it.target
  }
}

#let todo(body) = { // je voudrais améliorer cela
  set text(red)
  [TODO #body]
}

#let quest(body) = {
  set text(navy, style:"italic")
  [$bullet.tri$ #body]
}

#let resp(body) = {
  [#body]
}

#title[Response to Associate Editor]
The authors would like to thank the associate editor for providing very useful suggestion, which have led to a through rethinking of the scope of the manuscript and positioning with respect to the state of the art. 
Below are our point-by-point responses to the associate editor's comments.

= General remarks
#quest()[Overall, the authors are missing comparisons to their main competition in the space of estimating ocean surface currents. There are a wide variety of methods ranging from traditional DA with ocean general circulation models to more data-driven/physics hybrids, to newer approaches with AI/ML.

The authors leave out key historical context of the development of ocean data assimilation and its interaction with the altimeter community and observation-driven products generated closer to the satellite user community. I'd like to see the introduction give a broader context of the evolution of ocean DA and how the ocean DA and altimeter communities interacted over that history in order to provide the context of why a product driven by assimilating a single satellite measurement type (sea surface height) is still a valuable enterprise.]

#resp()[The introduction has been largely remanufactured. 
In cunjunction with a clarification of the scope of the reported study, we now position ourselves in the context of mapping surface ocean state key variables from altimeter observations, rather than general data assimilation for (3D plus time) ocean dynamics. ]

#quest()[Overall, I'm curious why the authors choose QG. I assume the answer is cost, and a singular focus on the ocean surface - sea level and currents. However, the authors' chosen modeling approach also has deficiencies and breaks down away from very controlled settings. So further justification for the value of this approach could still really help the paper demonstrate its relevance today.

However, there are also other hybrid data-driven/physics products that have been around for years as well that hare not mentioned here in context either, and it would be useful to describe those as well - OSCAR (https://www.esr.org/data-products/oscar/), GlobCurrent (https://www.copernicus.eu/en/globcurrent), and BOSC (https://scixplorer.org/abs/2022osts.confE.225C/abstract?fromADS=true&ads_compat=1)]

#resp()[The choice of using QG is indeed guided by the focus on reconstructing surface dynamics, targeting scales corresponding to (small) mesoscale flows which are essentially balanced, with one strong advantage of QG being its simplicity and its reduced order (one prognostic variable). 
We were also motivated by previous results (starting with @UbelmannEtAl2016, with the most recent implementation described in @LeGuillouEtAl2025), which use QG as a "dynamical interpolator" for altimetry data.
In this context, using QG was introduced to improve the spatio-temporal mapping of SLA and surface currents using optimal interpolation technics, on which many products were (and are still) based on -- such as BOSC, OSCAR or GlobCurrent, which  essentially apply geostrophy on Sea Level Anomaly gridded products, combined with a simplified model for the near-inertial and Ekman dynamics.
Using a QG model obviously discards application to equatorial dynamics, but to date, no other spatio-temporal mapping of surface variables using other methods has been reported -- although an implementation with a RSW model is under investigation (Le Guillou, personal communication).
We have clarified this in the revised manuscript #todo()[lines]]

#quest()[In terms of the method, the authors neglect some critical aspects of data assimilation - the prior is not simply a regularization, data assimilation is derived from Bayesian Inference and is inherently a cycled process, and the weak constraint formulation of 4D-Var is specifically designed to address model error. These points cannot be ignored and need to be incorporated into the approach if the authors wish to advance with the data assimilation claims.

Although the authors describe a DA approach, they ultimately freeze initial conditions and focus on using backpropagation to estimate model parameters to minimize truncation error in QG. I would call this more of a model error estimation study and remove the discussion of DA since it doesn't really seem like it belongs here. If the authors want to stay with DA terminology then I would recommend adding sections where you are jointly estimating state and model error.

The point of DA is that there is error in all of the inputs, and we derive a sound and robust methodology to come to mathematically valid solutions given those uncertainties. I think it would significantly add to the manuscript to take this next step.]

#resp()[We do agree that we used the term "data assimilation" in a somewhat unconventional way, and that the proposed methodology can be seen as a parameter estimation problem. 
In the process of clarifying the scope of the manuscript, we also curated this point. 
In the meantime, however, and for the sake of generality, we also introduce additional tests wherein initial and boundary conditions are estimated, thus getting closer to a more standard 4Dvar formulation. 
As the main focus of the paper is to show that mapping SLA and surface currents with a QG model can be improved using a physics-based error model, we do not which to pursue further the corresponding investigation, which would require a dedicated study to address the specification of error covariance, for one thing, as well as observation error.]

#quest()[I recommend three large advances for publication: (1) expand to a real-data scenario and compare to competing products, (2) implement a proper weak constraint 4D-Var, (3) include the background prior for IC uncertainty or remove the data assimilation terminology from the manuscript altogether and simply call it model parameter estimation.]

== Specific comments
#quest()[The Plain Language Summary is a bit misleading:

"To fill the gaps, observations are integrated into numerical simulations that are usually performed using simplified models of ocean dynamics"

No I would say that observations are assimilated into some of the most sophisticated numerical models of the oceans that we have available.

"State-of-the-art reconstruction methods are built upon the reduced-gravity quasi-geostrophic model, which is a simplification of a more extensive framework, the multilayer quasi-geostrophic system."

State of the art reconstruction methods are certainly not built on reduced gravity QG models. I'm not sure what applications the authors have in mind here. Leading reconstructions are built from primitive equation models that behave very much liked stacked shallow water equations models. QG is inadequate for strong mesoscale and smaller jets and eddies and is invalid in the Tropics towards the equatorial band.]

#resp()[TODO]

#quest()[**L 13-15: Abstract**

"Ocean surface reconstruction through variational assimilation (VA) of partial, satellite15 acquired observations is often performed using reduced-order models."

This is just not accurate. This is one method that is used, and not the leading one. Most ocean currents products used operationally and by operators at sea come from one of the leading global ocean forecasting systems, such as the U.S. Navy's GOFS built on HYCOM and NCODA DA, or the Mercator Ocean system. And retrospective analysis such as SODA, HYCOM, GLORYS typically provide historical ocean surface currents analyses.

The quasi-observational products that come from QG-DA are another class of products that need to be put in full context with the broader ecosystem of available ocean surface currents products. I'm not against it, but QG models in general are not the best fit for this application as resolutions increase or a global product is sought.]

#quest()[**L 28-30:**

"Validation is performed using two different reference datasets, a three-layer quasi-geostrophic double-gyre simulation and the eNATL60 simulation, both with observations retrieved by an OSSE along SWOT-like tracks. "

I would expect to see an example with real data to show that this approximation actually does capture the truncation error correction and that this can be verified against observational data.]

#quest()[**L 67-70:**

"In order to efficiently perform DA, observations are often assimilated into so-called reduced-order models (models that rely on simplified frameworks to emulate ocean system dynamics), although not exclusively (Mogensen & Balmaseda, 2012; Cooper & Haines, 1996)."

I think this is a bit backwards. DA came out of operational numerical weather prediction (NWP) and migrated to the ocean community through the use of full scale ocean general circulation models, e.g. from Tony Rosati at GFDL, Jim Carton from UMD, Keith Haines in the UK, Dave Behringer at NCEP, and others at NASA and NCAR. Assimilation using reduced order models is a special case of this larger effort.]

#quest()[**L 85-86:**

"Although promising, these methods required many subsurface observations to infer reliable statistics thus preventing their application to the wide ocean."  
That may have been true in the late 1980s and early 1990s, but today we have 20+ years of Argo data, which give extensive coverage of the subsurface ocean, relative to that era. I would expect any method today to utilize these data at least for validation if not also for calibration and assimilation.]


#quest()[**L 90-91:**

"VA consists in performing successive iterations of a numerical model, from which reconstruction error is assessed. "  
It sounds like you're talking bout 4D-Var. If so, you should just say 4D-Var. If you are speaking more generally about variational DA then this description is not general and should be revised.]


#quest()[**L 101-103:**  
"With the recent launch of the Surface Water and Ocean Topography (SWOT) mission (Fu et al., 2024) has come the perspective of sea surface reconstruction with unprecedented resolution (Benkiran et al., 2026)."  
If your target is SWOT observations, then I'm skeptical that QG can resolve the strength of jet and eddy dynamics that SWOT captures. A 1.5-layer QG model is going to be limited in terms of (a) what regions it can apply to, and (b) what features it can resolve. Do you have a strategy for how you plan to expand this method to apply to all regions globally?]

#quest()[**L 129:**

"We first use a three-layer QG double gyre simulation as reference to monitor truncation-only error mitigation and discuss the relevancy of the parameterized field as a proxy for the sublayer stream function. "  
A QG model will struggle with rapid variations in bathymetry, so this is probably not the ideal reference outside of the deep ocean. It's a reasonable step to validate your chain of reasoning, however as a reader I'm a bit hesitant to follow that chain without a promise of payoff versus a more realistic reference. From a writing perspective, I'd lead with the validation against a full scale PE simulation and ideally 3D ocean reanalysis and then use the connection to QG3 as a step towards that within the text.]

#quest()[**L 135-136:**  
"In this section, we present a modified reduced-gravity QG model that aims at capturing the surface currents while taking into account the sub-surface dynamics"

What do you mean by surface currents here? 0.5m depth? 15m depth? This changes the modeling, observation, and DA approach and it would be helpful if you were more clear here.]

#quest()[**L 145:**

"layers of fluid with constant vertical properties"  
For clarity I would say: "layers of fluid, each with internally constant vertical properties"  
I also think "vertical properties" could be made more explicit - that's a bit vague.]

#quest()[**L 179:**

"non-linear" Change to: "nonlinear"]


#quest()[**L 222-223:**

I think the multi-arrow subscript is unnecessarily complicating the notation here. Something simple like "c" and "t", or "clin" and "trop", for baroclinic and barotropic would be more readable.

As you start discussing the baroclinic and barotropic modes here, I'm a bit unclear as to whether you intend to pursue a 1.5-layer type model with an abyss or a full column with bathymetry, since the barotropic mode is only resolved in the latter. It would help if this was made clearer in the beginning o the modeling section.]

#quest()[**L 249:**  
This looks like 4D-Var, but you don't say that here. There is extensive literature on 4D-Var, and the various ways to implement 4D-Var and I see none of that referenced here. You've not discussed how you've linearized the model, derived the adjoint, implemented the nonlinear optimization of Gauss-Newton (are you using incremental 4D-Var or another variant, are you applying PCG or another method for the inner loop?). This can't just be swept into equation (21) without implementation details.  
This is also written as strong-constraint 4D-Var, and yet your'e discussing model error estimation. So it would be natural to discuss the weak-constraint form and to include your model error estimation into the 4D-Var itself via the weak constraint model error term.]

#quest()[**L 252-253:**

The background term does more than regularize the optimization problem, it carries forward the prior from the previous DA cycle. Without a cycled system this is not data assimilation, you're simply applying the DA analysis update, which is only half of a single DA cycle.]

#quest()[**L 255-257:**

"Indeed, when performing data assimilation using multilayer QG models, it is often difficult to obtain a precise a priori estimation for the subsurface flow that can be used as a background term"  
This is one of the main objectives of data assimilation.]


#quest()[**L 257-259:**

"Since this term is solely there to ensure the well-posedness of the minimization problem, the background regularization can be replaced by any cost function that would enforce an a priori knowledge on the dynamics"  
This is false. This is not the sole reason for this term. The term is derived from the Gaussian approximation applied within Bayesian Inference. The prior is a required input for a valid Bayesian Inference, and it cannot be derived directly - in practice it typically requires a cycled process to estimate this with any accuracy or reliability.]

#quest()[**L 268:**

I'm not sure I understand what you mean by a linear combination of psi and 0.]

#quest()[**L 270-273:**

I'm not sure I understand the relevance of the Hurlburt (1986) example. Increasing the number of layers changes the number of resolved vertical modes. If you add bathymetry this automatically changes the flow. The implied applications are different.]

#quest()[**L 276-277:**

"Since the focus of this paper is to address the unknown sublayer dynamics, we restrict ourselves to estimating parameters that connect only to this variable in the optimization"  
I'd like more clarity in the phrasing. You've chosen QG dynamics, so the sublayer dynamics is not unknown. If you're saying that you want to calibrate the sublayer via surface observations, then I think it would be more clear to say that, and then indicate what parameters of the sublayer approximation you are calibrating based on the observed data.]

#quest()[**L 307:**

Unless I'm misreading equation (25) and (26), it looks like you've lost the background error covariance estimate and therefore fully broken from the Bayesian theory that DA is founded on. It looks to me like you're blurring the line between weak constraint and strong constraint 4D-Var, and I think it would serve you to gain clarity here and present the full weak constraint formulation so that the model error receives its own term and is not merged with the prior.]

#quest()[**L 311:**

"Replacing the usual background state related regularization by this physics-based formulation is inspired by physics-informed neural networks"  
You can't replace the background prior if you're working with a chaotic system. The initial state cannot be known exactly - this is inherent to the problem statement - and requires the prior to describe your uncertainty in that state.]


#quest()[**L 316-317:**

"It brings more flexibility in the optimization process and allows the model to stir away from the RG framework. "  
Again, this is the purpose of weak constraint 4D-Var.]


#quest()[**L 336-229:**

Based on your description of the implementation, it is unclear whether this is actually 4D-Var or rather an implementation more like Soviet et al. (2025) where the optimization is solved using ML machinery. However, Solvik et al showed that the Gauss-Newton method can be recovered or approximated based on the implementation approach. You would need to discuss your implementation here and how it either (a) fits in their framework, or (b) solves Guass-Newton directly and whether this agrees with conventional 4D-Var (or in your case specifically the weak constraint 4D-Var).]

#quest()[**L 347:**

"an[d] includes" Typo.]

#quest()[**L 353:**

" in performances only" Change to: " in performance only"]

#quest()[**L 368: Ligure 1:**

It would be useful if you put the effective longitude and latitude labels on the axes based on your Coriolis parameters and Rossby radius settings in the QG model.]

#quest()[**L 371:**

"model performances are evaluated" Change to: "model performance is evaluated"  
Please correct this throughout the manuscript.]

#quest()[**L 389:**

This is a pretty small domain compared to a typical ocean application. I would expect the entire domain to be analyzed. If the authors are running out of GPU memory then I'd suggest at least running the full domain tiled to show that the approach can be scaled to a realistic application.]

#quest()[**L 413:**

"Therefore, [the] cost"]

#quest()[**L 462: Figure 4:**

It would add to the utility of the figure to include error maps as well, versus the reference.

In general, I think too much time is spent on the QG3L comparison. You could keep the scope limited (i.e. the two small regions rather than full coverage of the domain) and simply move most of these results to the supplemental material, and instead focus the results primarily on the realistic OSSE. The QG3L results seem somewhat contrived anyway since you're estimating known dynamics from the same family. To me that is more of a code-check (i.e. make sure the code is working correctly) than a useful scientific result, though it is good validation of the method's implementation.

The manuscript would have significantly more impact and relevance if the authors added a final section using real data from SWOT and operational altimeters to show their method improves upon their own 1-layer QG estimate as well as the DUACS estimate and/or some other operational currents products in this region, which would require some validation against a reference truth like drifter paths. But this could be applied in the same Gulf Stream region.

It might also be worth mentioning GOFLOW, which claims to achieve highly accurate currents in this region as well.]

// #bibliography("biblio.bib")
