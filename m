Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609188;
	b=yhn0hl/7DiA6AWh8YzFzqMbGpnxXH98e/ed3XyekzT74Nia5r6uDdNda53gPhWtEcY52
	 GAIPK8/PM58nltYkFIyHJPCFwgK0Ynp86AVN0iH13Muf0QvTIrvq6Dc3TvTtTwg7JPHXT
	 ASEzcqHzZ7NVeVRPe9LdFpbObmACS7Xws+4WIm6v3d+m+w75yFIxkcHP9/2VbmvfZPMjn
	 JuF0Lx1MTqlWZOxDdQv55iSbrIkr98XXKlaRNqvvW60c97xDrqpeXyTljYSL0//snB4mT
	 Deyt9gS9Ubd2MnfFpWw/ikkYJUjPVL1R4r6bvtgr46AhF1j1VM7H/6o3zMvx8mAZneQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609188;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=xYrhpG9k1t7GWJTi9OjRJZHRSm0G2bbqYcPUMS0a8GY=;
	b=UA+fMQqEquQfOJYspwz5IObVnTHTvCLchnCT1zNc9Q46KJAWRJcucqly5ncSQMBHXFYy
	 0gen9J12GqVWvPibwlL9+NHFEUdCpWey34gCmaaaRPAUeRHsib3PM+mu1OsCm+MJw9tzM
	 sPILQQZEweY2qDqKMwL6V0yFLtHVExFx2onplcZRgyuuMhamXxbQMhm7XBkYievP8fzIV
	 d9JKLhI2ewBSTQm4Ff3E+pl/DdhO/FDOZ0b0KnSeZxSry2BM6C3CSt3uf861BkRVIv7Om
	 hdWM5EbOyEGHnHILvF8DiqvK5dtLF69WfsMpuf60vFIRgxTrbO6Ebx1ibJEA80tqx2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fuugbPIN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B6B606A331
	for <keys@linux.kernel.org>; Fri, 18 Dec 2026 15:53:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fuugbPIN
Received: by smtp.kernel.org (Postfix)
	id 58DB41F000DD; Fri, 18 Dec 2026 15:53:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 062F91F000E4;
	Fri, 18 Dec 2026 15:53:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797609188;
	bh=xYrhpG9k1t7GWJTi9OjRJZHRSm0G2bbqYcPUMS0a8GY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fuugbPINOEsRfBhWiI9WZluzvyDzefu1MNkg9T/cgKvWL82yyzZh8Hkuu4pWDqKiY
	 cZnc1P3z4mygc4YIvlJpyEGaRIY7680zvS+HI18cBb6Q5dBjopPDMPFJl3mEsCutf5
	 3uVghXQ/cQ9fo1XxN6KZCdcwtFvIj7VvUvSurSUsfR7buRPHCEvj89GJLAgJ88jBTD
	 VMsDNdm3lWxwSz8P3NQYXM+JDDThhN/P84xNRD5+vEf1et2CO6LSQ8WFUujfH7mwIE
	 OO0IonAgphKB3rseYhrt/KUbNUMa6lP9W/owqxxnHvgIa9nDvLAJtW7UZWc9O8lUWK
	 0AKEMS4+i8IHA==
Date: Fri, 18 Dec 2026 10:53:07 -0500
From: Konstantin Ryabitsev <mricon@kernel.org>
To: Greentime Hu <green.hu@gmail.com>
Cc: keys@kernel.org
Subject: Re: Update key for Greentime
Message-ID: <20261218-vegan-cerise-degu-e635a1@toolbx>
References: <CAEbi=3dzixazPKUMWbwuPtSAixFkO+ZObS+g5G5ijiUjR0Gcgg@mail.gmail.com>
X-Mailing-List: keys@linux.kernel.org
List-Id: <keys.linux.kernel.org>
List-Post: <mailto:keys@linux.kernel.org>
List-Help: <mailto:keys+help@linux.kernel.org>
List-Subscribe: <mailto:keys+subscribe@linux.kernel.org>
List-Unsubscribe: <mailto:keys+unsubscribe@linux.kernel.org>
List-Owner: <mailto:keys+owner@linux.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CAEbi=3dzixazPKUMWbwuPtSAixFkO+ZObS+g5G5ijiUjR0Gcgg@mail.gmail.com>

On Fri, Dec 18, 2026 at 10:36:38PM +0800, Greentime Hu wrote:
> gpg --export --armor 9CF2385977E6DDDF4D8A10C00B134119D94797F5

Sorry, your mail doesn't actually contain the key. Please resend.

-K
