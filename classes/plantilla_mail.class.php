<?php 
class Plantilla_mail{

	function genera_plantilla($data,$tipoplantilla){
		$data['MENSAJE'] = str_replace(array("\r\n", "\n\r", "\r", "\n"), "<br/>",$data['MENSAJE']);
		switch ($tipoplantilla) {
			case 'pedido':
				$data['TITULO'] = "XENIO Pedido";
				$plantilla['TITULO'] = $data['TITULO'];
				$plantilla['PLANTILLA'] = $this->plant_pedido($data);
			break;
			
			default:
				$plantilla['PLANTILLA'] = $data['MENSAJE'];
			break;
		}

		return $plantilla;

	}

	function plant_pedido($data){
		$plantilla = '
			<div style="background-color: #C4C8C9;">
				<table border="0" cellpadding="0" cellspacing="0" width="100%" align="center">
					<tbody>
						<tr>
							<td align="center" valign="top" style="padding:0 20px;">
				
								<table style="max-width: 600px; width: 100%; padding: 10px; margin:0 auto; border-collapse: collapse;">

									<tr>
										<td align="center" valign="top" style="padding:20px 0 10px;">
											<img width="20%" style="height:auto; line-height:100%; outline:none; text-decoration:none; display:block; margin:20px auto 0; border:0!important; width:250px!important" src="https://xenio.mx/erpappV2/files/PlantillasCorreo/PlantillaXenio1/Xenio-Logotipo-Micro-FC.png">
										</td>
									</tr>

									<tr>
										<td align="center" valign="top" bgcolor="#ffffff" style="border-radius: 16px; padding:0 32px;">
											<table border="0" cellpadding="0" cellspacing="0" width="100%" align="center">
												<tbody>
													<tr>
														<td align="center" valign="top">
															<table border="0" cellpadding="0" cellspacing="0" width="100%" align="center">
																<tbody>
																	<tr>
																		<td align="center" valign="top" style="font-family: Google Sans,Roboto,Helvetica,Arial,sans-serif;font-size:26px; color:#212121; line-height:39px; font-weight:500; padding: 15px 0 10px;">
																			%TITULO%
																		</td>
																	</tr>
																</tbody>
															</table>
														</td>
													</tr>

													<tr>
														<td align="center" valign="top">
															<table border="0" cellpadding="0" cellspacing="0" width="100%" align="center">
																<tbody>
																	<tr>
																		<td align="left" width="30%" valign="top" style="font-family:Google Sans,Roboto,Helvetica,Arial,sans-serif;font-size:18px; color:#7E7A7A; line-height:25px; font-weight:700; padding:10px 0 20px">
																			%MENSAJE%
																		</td>
																	</tr>
																</tbody>
															</table>
														</td>
													</tr>

												</tbody>
											</table>
										</td>
									</tr>

									<tr>
										<td>
											<p style="margin:20px 0;"></p>
										</td>
									</tr>

									<tr>
										<td align="center" valign="top" bgcolor="#ffffff" style="border-radius: 16px; padding:0 32px;">
											<table border="0" cellpadding="0" cellspacing="0" width="100%" align="center">
												<tbody>
													<tr>
														<td align="center" valign="top">
															<table border="0" cellpadding="0" cellspacing="0" width="100%" align="center">
																<tbody>
																	<tr>
																		<td align="center" valign="top" style="font-family: Google Sans,Roboto,Helvetica,Arial,sans-serif;font-size:26px; color:#212121; line-height:39px; font-weight:500; padding: 15px 0 10px;">
																			¿Qué es Xenio?
																		</td>
																	</tr>
																</tbody>
															</table>
														</td>
													</tr>

													<tr>
														<td align="center" valign="top">
															<table border="0" cellpadding="0" cellspacing="0" width="100%" align="center">
																<tbody>
																	<tr>
																		<td align="center" width="30%" valign="top" style="font-family:Google Sans,Roboto,Helvetica,Arial,sans-serif;font-size:18px; color:#7E7A7A; line-height:25px; font-weight:700; padding:10px 0 15px">
																			Creación	
																		</td>
																		<td align="center" width="40%" valign="top" style="font-family:Google Sans,Roboto,Helvetica,Arial,sans-serif;font-size:18px; color:#7E7A7A; line-height:25px; font-weight:700; padding:10px 0 15px">
																			Innovación
																		</td>
																		<td align="center" width="30%" valign="top" style="font-family:Google Sans,Roboto,Helvetica,Arial,sans-serif;font-size:18px; color:#7E7A7A; line-height:25px; font-weight:700; padding:10px 0 15px">
																			Equipo	
																		</td>
																	</tr>
																</tbody>
															</table>
														</td>
													</tr>

													<tr> <!-- Linea separadora -->
														<td height="1" align="left" valign="top" bgcolor="#e0e0e0" style="line-height:1px;">
														</td>
													</tr>

													<tr>
														<td>
															<p style="margin:20px 0;"></p>
														</td>
													</tr>

													<tr> <!-- Aqui comienza una sección --> 
														<td align="center" valign="top" style="padding: 10px 0">
															<table border="0" cellpadding="0" cellspacing="0" width="100%" align="center">
																<tbody>
																	<tr>
																		<td width="" valign="top" style="padding-right: 20px;">
																			<table border="0" cellpadding="0" cellspacing="0" width="250" align="center">
																				<tbody>
																					<tr>
																						<td align="center" valign="top" style="font-family:Google Sans,Roboto,Helvetica,Arial,sans-serif;font-size:18px;color:#212121;line-height:27px;font-weight:500;padding-bottom:6px;padding-top:0px">
																							¿Sabías qué…?
																						</td>
																					</tr>
																					<tr>
																						<td align="left" valign="top" style="font-family:Roboto,Helvetica,Arial,sans-serif;font-size:14px;color:#757575;line-height:21px">
																							La factura electrónica es un documento que comprueba la realización de una transacción comercial entre un comprador y un vendedor.
																							<br><br>
																							La cual puede ser generada, transmitida y resguardada utilizando medios electrónicos.

																						</td>
																					</tr>
																					<tr>
																						<td align="left" valign="top" style="padding:20px 0px">
																							<table border="0" cellpadding="0" cellspacing="0" align="left">
																								<tbody>
																									<tr>
																										<td align="left" valign="top">
																											<table cellspacing="0" cellpadding="0">
																												<tbody>
																													
																													<tr>
																														<td style="border-radius:8px;background-color:#005F86;color:#ffffff!important;text-align:center;vertical-align:middle" align="center">
																															<a style="display:block; border-radius:8px; color:#ffffff; text-decoration:none; font-family:Roboto,Helvetica Neue,Helvetica,Arial,sans-serif; font-size:14px; line-height:21px; font-weight:500; border-top:8px solid #005F86; border-right:16px solid #005F86; border-bottom:8px solid #005F86; border-left:16px solid #005F86; text-align:center;white-space:nowrap; letter-spacing:0.25px" href="https://xenio.mx/" target="_blank">
																																Conocer más
																															</a>
																														</td>
																													</tr>
																												</tbody>
																											</table>
																										</td>
																									</tr>
																								</tbody>
																							</table>
																						</td>
																					</tr>
																				</tbody>
																			</table>
																		</td>
																		<td width="" style="" valign="top">
																			<img width="" style="border-radius:5px;height:auto; line-height:100%; outline:none; text-decoration:none; display:block; border:0!important; max-width:260px!important" src="https://xenio.mx/erpappV2/files/PlantillasCorreo/PlantillaXenio1/bg-showcase-1.jpg">
																		</td>
																	</tr>
																</tbody>
															</table>
														</td>
													</tr> <!-- Aqui termina una sección -->
													
													<tr> <!-- Linea separadora -->
														<td height="1" align="left" valign="top" bgcolor="#e0e0e0" style="line-height:1px;">
														</td>
													</tr>
													
													<tr> <!-- Aqui comienza una sección -->
														<td align="center" valign="top" style="padding: 25px 0 10px">
															<table border="0" cellpadding="0" cellspacing="0" width="100%" align="center">
																<tbody>
																	<tr>
																		<td width="" style="" valign="top">
																			<img width="" style="border-radius:5px;height:auto; line-height:100%; outline:none; text-decoration:none; display:block; border:0!important; max-width:260px!important" src="https://xenio.mx/erpappV2/files/PlantillasCorreo/PlantillaXenio1/bg-showcase-2.jpg">
																		</td>
																		<td width="" valign="top" style="padding-left: 20px;">
																			<table border="0" cellpadding="0" cellspacing="0" width="250" align="center">
																				<tbody>
																					<tr>
																						<td align="left" valign="top" style="font-family:Google Sans,Roboto,Helvetica,Arial,sans-serif;font-size:18px;color:#212121;line-height:27px;font-weight:500;padding-bottom:6px;padding-top:0px">
																							Los 3 beneficios de generar facturación electrónica en tu negocio con XENIO
																						</td>
																					</tr>
																					<tr>
																						<td align="left" valign="top" style="font-family:Roboto,Helvetica,Arial,sans-serif;font-size:14px;color:#757575;line-height:21px">
																							1.	Genera venta y facturación desde la misma plataforma
																							<br>
																							2.	Evita duplicar la captura de información
																							<br>  
																							3.	Envía al instante archivos PDF y XML
																							<br>

																						</td>
																					</tr>
																					<tr>
																						<td align="right" valign="top" style="padding:20px 0px">
																							<table border="0" cellpadding="0" cellspacing="0" align="right">
																								<tbody>
																									<tr>
																										<td align="right" valign="top">
																											<table cellspacing="0" cellpadding="0">
																												<tbody>
																													
																													<tr>
																														<td style="border-radius:8px;background-color:#005F86;color:#ffffff!important;text-align:center;vertical-align:middle" align="center">
																															<a style="display:block; border-radius:8px; color:#ffffff; text-decoration:none; font-family:Roboto,Helvetica Neue,Helvetica,Arial,sans-serif; font-size:14px; line-height:21px; font-weight:500; border-top:8px solid #005F86; border-right:16px solid #005F86; border-bottom:8px solid #005F86; border-left:16px solid #005F86; text-align:center;white-space:nowrap; letter-spacing:0.25px" href="https://xenio.mx/" target="_blank">
																																Conocer más
																															</a>
																														</td>
																													</tr>
																												</tbody>
																											</table>
																										</td>
																									</tr>
																								</tbody>
																							</table>
																						</td>
																					</tr>
																				</tbody>
																			</table>
																		</td>
																	</tr>
																</tbody>
															</table>
														</td>
													</tr> <!-- Aqui termina una sección -->
													
													

													<tr> <!-- Linea separadora -->
														<td height="1" align="left" valign="top" bgcolor="#e0e0e0" style="line-height:1px;">
														</td>
													</tr>
													
													<tr>
														<td align="center" valign="top" style="font-family:Google Sans,Roboto,Helvetica,Arial,sans-serif;font-size:18px;color:#212121;line-height:27px;font-weight:700;padding:20px 0 10px">
															Contáctanos
														</td>
													</tr>

													<tr> <!-- Aqui empieza la sección de contactanos -->
														<td align="middle" style="">
															<table cellpadding="0" cellspacing="0" border="0" width="100%">
																<tbody>
																	<tr>
																		<td valign="top" style=""> <!-- padding: 0 30px; -->
																			<table cellpadding="0" cellspacing="0" border="0" width="100%">
																				<tbody>
																					<tr>
																						<td style="padding: 0 10px;"  width="50%" align="left">
																							<table cellpadding="0" cellspacing="0" border="0">
																								<tbody>
																									<tr>
																										<td style="padding: 0 10px; color: #005F86;">
																											<img width="20%" style="height:auto; line-height:100%; outline:none; text-decoration:none; display:block; border:0!important; width:30px;" src="https://xenio.mx/erpappV2/files/PlantillasCorreo/PlantillaXenio1/icon-globe-solid.png">
																										</td>
																										<td style="padding: 0 10px;">
																											<a href="https://xenio.mx/" align="left" style="font-family: sans-serif; font-size: 15px; font-weight:700; line-height:21px; color:black; text-decoration:none;">
																													xenio.mx
																											</a>
																										</td>
																									</tr>
																								</tbody>
																							</table>
																						</td>
																						<td style="padding: 0 10px;"  width="50%" align="left">
																							<table cellpadding="0" cellspacing="0" border="0">
																								<tbody>
																									<tr>
																										<td style="padding: 0 10px; color: #005F86;">
																											<img width="20%" style="height:auto; line-height:100%; outline:none; text-decoration:none; display:block; border:0!important; width:30px;" src="https://xenio.mx/erpappV2/files/PlantillasCorreo/PlantillaXenio1/icon-envelope-solid.png">
																										</td>
																										<td style="padding: 0 10px;">
																											<p align="left" style="font-family: sans-serif; font-size: 15px; font-weight:700; line-height:21px;">
																													xenioerp@gmail.com
																											</p>
																										</td>
																									</tr>
																								</tbody>
																							</table>
																						</td>
																					</tr>
																					<tr>
																						<td style="padding: 0 10px;"  width="50%" align="left">
																							<table cellpadding="0" cellspacing="0" border="0">
																								<tbody>
																									<tr>
																										<td style="padding: 0 10px; color: #005F86;">
																											<img width="20%" style="height:auto; line-height:100%; outline:none; text-decoration:none; display:block; border:0!important; width:30px;" src="https://xenio.mx/erpappV2/files/PlantillasCorreo/PlantillaXenio1/icon-phone-alt-solid.png">
																										</td>
																										<td style="padding: 0 10px;">
																											<p align="left" style="font-family: sans-serif; font-size: 15px; font-weight:700; line-height:21px;">
																													+52 961 610 54 65
																											</p>
																										</td>
																									</tr>
																								</tbody>
																							</table>
																						</td>
																						<td style="padding: 0 10px;"  width="50%" align="left">
																							<table cellpadding="0" cellspacing="0" border="0">
																								<tbody>
																									<tr>
																										<td style="padding: 0 10px; color: #005F86;">
																											<img width="20%" style="height:auto; line-height:100%; outline:none; text-decoration:none; display:block; border:0!important; width:30px;" src="https://xenio.mx/erpappV2/files/PlantillasCorreo/PlantillaXenio1/icon-phone-alt-solid.png">
																										</td>
																										<td style="padding: 0 10px;">
																											<p align="left" style="font-family: sans-serif; font-size: 15px; font-weight:700; line-height:21px;">
																													+52 999 903 65 37
																											</p>
																										</td>
																									</tr>
																								</tbody>
																							</table>
																						</td>
																					</tr>
																					<tr>
																						<td style="padding: 10px;">
																						</td>
																					</tr>
																				</tbody>
																			</table>
																		</td>
																	</tr>
																</tbody>
															</table>
														</td>
													</tr> <!-- Aqui termina la sección de contactanos -->
												</tbody>
											</table>
										</td>
									</tr>
									<tr>
										<td>
											<p style="margin:20px 0;"></p>
										</td>
									</tr>
									<tr>
										<td align="middle" style="color:#7E7A7A;">
											<p align="center" style="font-family: sans-serif; font-size: 16px; font-weight:700; line-height:25px;">
												Síguenos en nuestras redes sociales
											</p>
											<table cellpadding="0" cellspacing="0" border="0" width="60%">
												<tbody>
													<tr>
														<td style="padding: 0 10px;"  width="20%" align="center">
															<table cellpadding="0" cellspacing="0" border="0">
																<tbody>
																	<tr>
																		<td align="center">
																			<a href="https://web.facebook.com/xenioerp?_rdc=1&_rdr" target="_blank">
																				<img width="20%" style="height:auto; line-height:100%; outline:none; text-decoration:none; display:block; border:0!important; width:35px;" src="https://xenio.mx/erpappV2/files/PlantillasCorreo/PlantillaXenio1/icon-facebook-brands.png">
																			</a>
																		</td>
																	</tr>
																	<tr>
																		<td>
																			<p align="center" style="font-family: sans-serif; font-size: 12px; font-weight:700; line-height:5px;">
																			</p>
																		</td>
																	</tr>
																</tbody>
															</table>
														</td>
														<td style="padding: 0 10px;"  width="20%" align="center">
															<table cellpadding="0" cellspacing="0" border="0">
																<tbody>
																	<tr>
																		<td align="center">
																			<a href="https://www.youtube.com/channel/UCnvwlHyOlUrCiigMR4RIHCA" target="_blank">
																				<img width="20%" style="height:auto; line-height:100%; outline:none; text-decoration:none; display:block; border:0!important; width:35px;" src="https://xenio.mx/erpappV2/files/PlantillasCorreo/PlantillaXenio1/icon-youtube-brands.png">
																			</a>
																		</td>
																	</tr>
																	<tr>
																		<td>
																			<p align="center" style="font-family: sans-serif; font-size: 12px; font-weight:700; line-height:5px;">
																			</p>
																		</td>
																	</tr>
																</tbody>
															</table>
														</td>
														<td style="padding: 0 10px;"  width="20%" align="center">
															<table cellpadding="0" cellspacing="0" border="0">
																<tbody>
																	<tr>
																		<td align="center">
																			<a href="https://instagram.com/xeniomx" target="_blank">
																				<img width="20%" style="height:auto; line-height:100%; outline:none; text-decoration:none; display:block; border:0!important; width:35px;" src="https://xenio.mx/erpappV2/files/PlantillasCorreo/PlantillaXenio1/icon-instagram-square-brands.png">
																			</a>
																		</td>
																	</tr>
																	<tr>
																		<td>
																			<p align="center" style="font-family: sans-serif; font-size: 12px; font-weight:700; line-height:5px;">
																			</p>
																		</td>
																	</tr>
																</tbody>
															</table>
														</td>
													</tr>
												</tbody>
											</table>
										</td>
									</tr>
									<tr>
										<td>
											<p style="margin:20px 0;"></p>
										</td>
									</tr>
								</table>
								
							</td>
						</tr>
					</tbody>
				</table>
			</div>';
		$search = array("%TITULO%","%MENSAJE%");
		$replace = array($data['TITULO'],$data['MENSAJE']);
		$plantilla = str_replace($search,$replace,$plantilla);

		return $plantilla;
	}

}


?>