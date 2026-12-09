Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796856769;
	b=4d+oIMqGQiUNnjN5nCy4/vJpm8x1RM0OFWHWqKotUGLReP8AQAYeIJULo9yy9gq0E+OI
	 iNJrWOBS4G3lpTCEIHCh++mDzcyZ8SohCEgKMTBKRnYaJ8fHWlpux9jfjwDz2UGM2etR5
	 8oDWxl/WPp8+iv259kRuwpJrFpG11VptvU/ZkTWqtfEYoOxeLHCTOg9+DHi1tGP9jzqlA
	 1knJKEjE8dpI0FchWU1yyiQAPcXb7CmKPbtBSZkMhdBJYa9dgUd282e2Z6Hx3feTpNrea
	 keFpOo+M04KPp7O5mUKQK1UJcb7k7o69k5Ju1vnyTcyEL7DvUsWxpwhD6429KAarmAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796856769;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/bANEugeil3dyYtZKjh9fwsMU0rt7GzYkfzGf4YMEwk=;
	b=UoIOKUGmbMnoTphfq749z1A0AvsMg9rmQLdO7+jfNROFH/+gju0fOqEvB1sM5YLLaeqZ
	 265Y5uzig8+61TBgDEhTYqpaqQgsn441vee1hEH4FZtdU0HZQHSpPuzO8OQQyyUatv4eR
	 2XmAR2iiBraaJP9eLnDBybvsINR6eJJ3Ji4hjHsCzfDoLFDN/8ROv/3UtOpD8puFZYd1O
	 rp0f0Fr5VfYJUQeNivGxBVSYQEPcFNBSpinPkR1nGkiVcMR1WM33g0nZ7kj+Kb4lLfXdk
	 z313WYfJP+NeWngGJ2fF/RPWuyXiiJV+WXXzmFRMwYVZnnFFT6MHe/zwwdco+ygPrVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lE3M0xPV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7138C606A31A
	for <keys@linux.kernel.org>; Wed,  9 Dec 2026 22:52:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lE3M0xPV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D44F21F0092B;
	Wed,  9 Dec 2026 22:52:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796856769;
	bh=/bANEugeil3dyYtZKjh9fwsMU0rt7GzYkfzGf4YMEwk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=lE3M0xPV0WaJmxnLGC7MGZpw94g47SBOxqtSK7OZODqC/0THHVp6R0sBn+vF6Ci0k
	 /ct6/nEN+Yq7yOJS+tNLxTC9f8QgwbLqoDTaHi8i0HMpnZXW9DtrksWmdSw+VvDd92
	 m+fU32gs7V1+CTpeykDM+0hlXrGxby3RAXTIuDS6wP2FpkwydDoyWbWTV53twkLl46
	 tktl8ti2XYjk43OcbuxwdFPM86QYCKrYACRzFSke7kY3OSakzCRAGL0ut1HIE0aT8a
	 iA/kC2vRwgbxhjX9n15o+ixVeecXfsc305gB2SckVfKsl0k+qQ2h5L0mVIeAB/CTlm
	 vLZzrQns8BfYA==
Date: Wed, 9 Dec 2026 17:52:48 -0500
From: Konstantin Ryabitsev <mricon@kernel.org>
To: James Bottomley <James.Bottomley@hansenpartnership.com>
Cc: keys@linux.kernel.org
Subject: Re: New P-384 gpg key for James Bottomley
Message-ID: <20261209-dexterous-opalescent-griffin-fefbbf@toolbx>
References: <8a5191734296dc4db2c44b63d327482f3b838897.camel@HansenPartnership.com>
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
In-Reply-To: <8a5191734296dc4db2c44b63d327482f3b838897.camel@HansenPartnership.com>

On Wed, Dec 09, 2026 at 01:55:07PM -0500, James Bottomley wrote:
> This eliminates all the P-256 authentication and encryption keys.  It
> keeps the expired signing keys for historical verification, but the P-
> 256 one is now expired from tomorrow.  I've added new signing,
> authentication and encryption keys based on TPM backed P-384
> (fortunately my new second hand laptop has a TPM that does this curve).
> Can you update my ssh key on kernel.org with the authentication key
> here?

Updated in both places.

-K
