Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524146;
	b=lk3Y1/IiX8IIV8hUbjxRedm+upwiHB7MDkJSl7zFrw3iKp949AGSQVWMVYmpD6yCRsbP
	 uMS+DSngYPlETCQHzRSLnWepGwuH9HWkz9EeyWURXwaJyHnu3aEPiLL7QDwGCvHO50TtL
	 mhiehNM9y1Qmhx8S6mvJ823tIV2jes2p+ILunS2PBDbehdenA6xduSqhvjsFxo7izM3gM
	 XTARGNckIHaVobvj5+IM2KJ9VsRLP4aRY9ODctwrMn1N6oTD4KQVcyy5P+vvo2wJ251AO
	 wfBr+JkloZrDcOc6Az430RAKiZraXddicD1rYHGaoeTZvFb5uAjzn3M+e4PT8hC/r6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524146;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=LbiO8F8tz2ORiisNP/rhyJS6Ueem/T6yt5MQgWQa9WA=;
	b=ClmIgv73u+MiZIhu86Nm8tr8vlEOvtCCu+opTECjNIVTjDfjZN4e5JekAWJbBltZM2CI
	 4wmEpeUbB8KT/6CHl6f51qNnLaKZgawvFZn+FxuhLpyCQ57oMsWQXqAadeTt/tXuiUJiz
	 Z2AjE+nqphdQBdXbtW6yZd+TASZ0XOUkBcZnr7fm8iumyxZafrCV4vlNXNRl61YbG8lxW
	 MIfQMK8g4LgCFGjInQA3tIOv6dr4sF9450rBmlyK6Eyw9fK7ol6PJps9tUPfVEIm/ZTU8
	 NmTKWpGNVbhLk7Hs9v3ScC8uqqrXDjO1b80Q15cwRL327Nqel0wdSpbdB1z587bhc/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=elBFLqlk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42454606A31D
	for <keys@linux.kernel.org>; Thu, 17 Dec 2026 16:15:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=elBFLqlk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 941A91F1E34E;
	Thu, 17 Dec 2026 16:05:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797523546;
	bh=LbiO8F8tz2ORiisNP/rhyJS6Ueem/T6yt5MQgWQa9WA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=elBFLqlkhwyr0NGQADxoCJO2eJTQhFoy3Cis4JfvNUvNzCzXvbtIPKjopjzva7EwZ
	 9ciiIDx0CNy3EVlqYZ89UYd8Ngj0af2tyqHv0+sOpIIx7xYpaT1UFKKEh4mNF2Fv+k
	 hqZPMilKNQoOqibraq8EJNwvrzwyo4wgshBc6ds7Ql0DmD4gXbsB+F/7pjIgPhUJbB
	 h0ym48WNPuakkVqKtmww1qTt6exv//VEorGNTWZl0TNCaNrXFwgSTWP7IOdP5aqxv4
	 cwPRXII2S9/ciKoXISuRKz0Bfh7TkGxGes8SWp+TK899Hwemoo7BAvEDdLnstYuDgc
	 EDdViiMlUII0A==
Date: Thu, 17 Dec 2026 11:05:45 -0500
From: Konstantin Ryabitsev <mricon@kernel.org>
To: Simon Horman <horms@vergenet.net>
Cc: keys@linux.kernel.org
Subject: Re: horms@kernel.org
Message-ID: <20261217-fast-honeybee-of-tornado-2546ec@toolbx>
References: <20261217093957.578C82008@madeliefje.horms.nl>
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
In-Reply-To: <20261217093957.578C82008@madeliefje.horms.nl>

On Thu, Dec 17, 2026 at 09:39:57AM +0000, Simon Horman wrote:
> -----BEGIN PGP PUBLIC KEY BLOCK-----

Updated, thanks!

-K
