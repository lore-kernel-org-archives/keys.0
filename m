Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609241;
	b=vxgH9nFjJK0yHQBdYQtL533ywC1QvCK9xNZ9cWZBHlXsRfZFwxONFGwmn4Z17foz7btR
	 +njsIxFQYwNC3lCmDMuQCkIraF0KWNO0PvOKV8H3eJQ4fBJGtrR95lqfNx6m7YOUDC4sV
	 jnMy7ecwNz/PCRKauWjyCipqChc00uL7+S017N+eAPEva8N07hDwsPUfh6kAOaS91VqFf
	 UfQ5j50ERW2KJ6KnEpDDr8WqPJtDAeIoK52E/02+0Nrq34tuuEQ4f9inOeKv9D3tWDDa/
	 5l4JQPydCIrJlDR8/NNA09dpQBtOfD5BR6nENZKZpYJcProeoNiJEkRFyxHnStq0waA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609241;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=8Iyqc06M4wIyNvh5neSAbAT2yYWxvhTv2KwbDJ169oU=;
	b=QoJ2Bp1w3kjW8mGdkrC0lJJASweW/HF9RhNreM7/XIF29DkjufEx5fyXvzLOmxLd6Df9
	 YS0x+ujetucHswqxDZRU+UuLjCnmZClgA6HRbQ5Z4ecDghRGiMiJ05Bss3VwpLQXB34mX
	 Zk3Qnd1ZZ447UH20o3H4ypV7E/jikudl52hYEYQfol+Cwo7S8xgHTa2glqH2+XBl34NNf
	 47peAlucb40THuWwVv87TlDbgB7CLrJg2bLvHDW9vCxfRPWSV5EJV2X+zrZHEIj7qrq2e
	 e0ChZgyY9SaJChuQmY02VhLQMj1rfio1jToQNrupQKBkeKDI2fu5+kOJb6O2Wybrvkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSy7hoLU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15DD4606A32E
	for <keys@linux.kernel.org>; Fri, 18 Dec 2026 15:54:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FSy7hoLU
Received: by smtp.kernel.org (Postfix)
	id EAFE21F000E4; Fri, 18 Dec 2026 15:54:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96D6F1F000DB;
	Fri, 18 Dec 2026 15:54:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797609240;
	bh=8Iyqc06M4wIyNvh5neSAbAT2yYWxvhTv2KwbDJ169oU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=FSy7hoLUv3s2S3ZHG8Zh4jUsqWwvoIKxxTArjsvG3wtVp/SBgOtmBL5UDYNGQNoXv
	 oME+pdJya/8+yOYUMFM+xhw7yZFOvaL2JvFnU99SmnnOHCbzk+c87FriLPtWWh+NQo
	 QEs/dzsy9K6Kwg3upeEnd6EdXQ8YPB7ZixR8u/awiQOmU+FzAlSvhrfIq+ydOTzHY/
	 bDn4WB4nO10yHwsUlZ9i8rOhIUVTBDmI+c6jS8k/Hv/ZlOoghLNQg4Dw4WnYkfhPOR
	 lPhad3tF9M3JrByv6kR+mXxrpvk4kd4MU+UCleFAQCgtzdZMqoYqMdmzyjKrEtLbio
	 VrdWcSFrJUJhw==
Date: Fri, 18 Dec 2026 10:53:59 -0500
From: Konstantin Ryabitsev <mricon@kernel.org>
To: Greentime Hu <green.hu@gmail.com>
Cc: keys@kernel.org
Subject: Re: Update key for Greentime
Message-ID: <20261218-fantastic-fox-from-mars-ab5d56@toolbx>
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

Oh, never mind, it does, it was just set as octet-stream, which is why it was
invisible in mutt. I'll process it.

-K
