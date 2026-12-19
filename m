Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.31
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797689219;
	b=4ldo9mMgy0NJ1r4xiruqnDaQOEv/I2+sFMZz4bfP6jGrO0wvDN6Zm4bYHJrg2nAD48cs
	 X5lv+y5uWNyJp9NHpSdYGgunUxCcp5qJDK/sheQNxGqbFfWeJxnQphjZ8fW+LuwuERcV6
	 pv5Gn2ZB8dL6m3FAH09pNBd99yuWn1QE+yB5nes+BT3+IS6Jd9+o91BlnpHc522cFqTu5
	 m6St5CMARNDVUpaoNShIPWKQT73ekxoxU8lHGtbSh0brYlok2I4Lxb0WwwOfQY/+HqES6
	 RNQqn6BcQAmTmy2H5SPZhq/Xf12Tl+jNHgWxbw63doEJv+TbA2vUZ1cKxyto+AVTcFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797689219;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=dEsi0Vc62jPHMsg3Cpvepx2ZpANfSqaSKmyninEEC4o=;
	b=WMfrLDkrqOEGR0pGhg08LMy2JX2ROqyu1SqMmCL5evY767cLZCp/sbB7PwHZilJLQYkU
	 gIwBpTcxsbTCjzH9M3EZapVkUKpkuKDq2juHpUr426RAv8sXjQ/k6ANxzPPVhPFlgvBXJ
	 JgGkdLeNB400Sfna7kRaF4d1PBkKE7UvykIcs7YhLlEDSRni3/0XYYiTmXqYl6Vq64wy3
	 p194DQAVIHJG0RrwH01m7T5Ck4uzRYKxGMHs6bpVfzFieEppj8mutDyqzi+G3f+gBgg0f
	 Hv4crQZKKQmFUKFeyyfDbN1UqUNfP8t1CUdqlTRLf0UCAbnPniQ0JL9QXSZSsxY+kTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wyuan.org;
	spf=pass smtp.mailfrom=wyuan.org;
	dkim=pass header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=NVpQzxVr;
	arc=none smtp.remote-ip=95.215.58.31
Received: from mta1.migadu.com (out-31.mta1.migadu.com [95.215.58.31])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7896E606A333
	for <keys@linux.kernel.org>; Sat, 19 Dec 2026 14:06:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7896E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=wyuan.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wyuan.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wyuan.org header.i=@wyuan.org header.a=rsa-sha256 header.s=key1 header.b=NVpQzxVr
X-Envelope-To: keys@linux.kernel.org
DKIM-Signature: a=rsa-sha256; bh=L2tP/2cpwUzgvaJbw6wDMxAAWTo05bm+OM+nUGHK+eA=;
 c=simple/simple; d=wyuan.org;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797689216; v=1; x=1798294016;
 b=NVpQzxVrpIfBpWV2jEqHXbPvFXM65Erc2Ds+VsNxYPhDLYrbv8GfqPMcKfpbHbBkUAGuQ4lE
 hqOeX/YModxugDXMnvcDN54fM4Ng0oVD5pv8unONnARKrSuKYPe6dd/TccEqHS7ap770y9Tv8Ca
 vuFJ+RnDVJGA9CLGOr/6+UlMcNfpfL+XSo6LBz7ckXASURF4JbZ1tAUuJ6U1SeJChSfwfS0dyXJ
 Ba1iZFyjLfe899Icei5tn7f3nAarH0khE/0FV4qT/P82//OePsLPOz7Z+Q0OAal6wt8NlVNHFMd
 fdItGK1N3BRiyD/OOezwlb/dmCTl7p2AuPwIT6yc5EVtQ==
X-Envelope-To: keys@linux.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0c543af5b33c4213;
	Sat, 19 Dec 2026 14:06:56 +0000
X-Mizu-Trace-ID: 0c543af5b33c4213
X-Migadu-Flow: FLOW_OUT
Date: Sat, 19 Dec 2026 22:06:49 +0800
From: Weijie Yuan <wy@wyuan.org>
To: Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <u.kleine-koenig@baylibre.com>
Cc: keys@linux.kernel.org
Subject: Re: New key from Weijie Yuan
Message-ID: <ayaPeY1NcdtwK300@wyuan.org>
References: <aySjdfHstQhuN7T_@wyuan.org>
 <ayZ9ZsqTvGiKqV5v@monoceros>
X-Mailing-List: keys@linux.kernel.org
List-Id: <keys.linux.kernel.org>
List-Post: <mailto:keys@linux.kernel.org>
List-Help: <mailto:keys+help@linux.kernel.org>
List-Subscribe: <mailto:keys+subscribe@linux.kernel.org>
List-Unsubscribe: <mailto:keys+unsubscribe@linux.kernel.org>
List-Owner: <mailto:keys+owner@linux.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ayZ9ZsqTvGiKqV5v@monoceros>

On Sat, Dec 19, 2026 at 01:57:52PM +0100, Uwe Kleine-König wrote:
> Hello,
> 
> On Fri, Dec 18, 2026 at 11:07:33AM +0800, Weijie Yuan wrote:
> > Here's my recently signed key. Should I better wait until
> > account issued and add a uid on it?
> 
> Adding the certificate to the keyring now is fine. When you add a new
> UID (be it kernel.org or a different one), just upload it to
> keys.openpgp.org and/or keyserver.ubuntu.com then Konstantin's (more or
> less) regular update job catches it without further human intervention.
> 
> Uploading works via:
> 
> 	gpg --export 8862F04A27CD3042 | curl -T - https://keys.openpgp.org
> 
> which outputs an URL for UID verification. Once that's done updating can
> be done using:
> 
> 	gpg --send-key --keyserver hkps://keys.openpgp.org 8862F04A27CD3042
> 
> . The latter method is also the way to go for keyserver.ubuntu.com (then
> obviously(?) use `--keyserver hkps://keyserver.ubuntu.com`).

Hi Uwe,

Thanks so much for the detailed instruction. Sure, I'll upload the
new certificate to the server once it get issued later.

> > -----BEGIN PGP PUBLIC KEY BLOCK-----
> > 
> > mQINBGrVyoMBEAC5tlBj5zkVvTHvwpIWelp03SDkYgftP2+bNkCtHbHH5ddzKt+C
> > DwLTmbnI7Px/4BUc0RKc0OXYq5iCF70Sx6ZXT/0yxxZd7m29O7HrWRVSAcl3qmTz
> > Oxs8QhGyA6PfuWWhtPbz9K9MKcQgJSpYePSduH7W0pa66N+weOzoUQp6Bzp3KCsr
> > [...]
> > 4IE4e/Zwr4GPPD62KYh55t1aCZzhIe8VLCtfK8fpuruTtD7EkOSarOerYHBVMo/d
> > SkfJ1yDTbFHCTT0ruqDaM1q95pyHNqf1zOGkEVk0NL2AU+4WnSa4MDOY0BN8KHsi
> > Wcfa3Z+rbsnokeqqenoeuSOQvsMGG0FiTt9mQxrlNFTmZR1MTh6IFV6s5LL1LqXC
> > 6pOZjoonGsfUmyLfBum+xOH+
> > =4ZwC
> > -----END PGP PUBLIC KEY BLOCK-----
> 
> The certificate looks fine, rsa4k with EdDSA/ECDH (256bit) subkeys,
> UID is signed by Guo Ren <guoren@kernel.org> and Barry Song
> <Baohua.Song@csr.com>, giving you depth 3 from gregkh.

Thanks for checking, fortunately I didn't do something stupied :-).
