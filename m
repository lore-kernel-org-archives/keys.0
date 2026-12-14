Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797229426;
	b=TbvrQ1mGbDOSvtFfpaR2I8vj/B9lHx4ztKDWiWD8aC+Qp2aCtEmS0T1qa5PvYsivFNfG
	 FDNqPnKWU7bOj+6GQPobOj7/X2tbxWJaS0tQP59t1S2pFk+BLY8c8Wvzc9LFMllLCH6fn
	 dYq72I8dMFHhzvpWf6wTgCW65cAlPpTsqkO4Y+bd8cPbPTu2Frkt3OynyZu7RsxqS6qlE
	 pnGQqeii4qc/oZDQ7QkkEk4KaOHIV8BvhuqhB0F0RBR4jwn5OCEUDf2QBdzySoLlJY+L1
	 2iypyVM8emNwPPsfHmjgKCYtNZ7LiJsrWAiwHX98FZ+Za0r3b112qG04Mm1fk2yzm4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797229426;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=TyzYZ8KfUiEd5WO5VIi5tzTTgUAb1LEpY6NkyPnX5Qo=;
	b=wOLS3kMGhRT7S/s+QSgTNrG8m7Ve4UqxneLk312Kl1XndYYmVwXBHunzOY//z1RUIwEp
	 8B31kNtmZRLsjefHnOWOYI6YOqh3xuEY6exp2cw4gxUBh0fsmlRcS8a1XMnOJcTc/LL3T
	 qsmU6zDGgpYsNlhvrMKjq7QEMOvv8JZGeC1q7K3iE1ok2J/bUYhxgUxF9C4rTqrhif+ak
	 xZ37Bvlr0Cx59rjN9m9ZRoBSNSyeMqIveIt144dDTBQE8olYys1dN+/19uTtUWTTOzL7w
	 ATcrwUH+ID+yv67SL68Ck57asPuMc/Gfrhel8eXR4CXSeAN5ZyQbz+m5wa5Vw9PUCKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RGBX1Rgv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87605606A31D
	for <keys@linux.kernel.org>; Mon, 14 Dec 2026 06:23:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RGBX1Rgv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2B571F00936;
	Mon, 14 Dec 2026 06:23:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797229426;
	bh=TyzYZ8KfUiEd5WO5VIi5tzTTgUAb1LEpY6NkyPnX5Qo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RGBX1RgvwgNO3+fmC7wuskfPP7AKJgjajzvmLvtwj7WPQMZO2j4WfHYnQoUX5rP5V
	 Y6F7nXgPNS0wR1ddh2NO7A2N3C7Nbo4yHbChxPQ9yjhPlhNucUn14DKhoVtKOkb5aG
	 0zfs+yL5eSvKh+kFeB7ycCkYh6ldFG5mNF1sZ4yTaJTO5GjoeOrdGQ1uZM7FG+oze9
	 W87uHpoqMb8z+2/Y7Yu/I5t9tkJSXV92HY1YDtVSMnf6l+jrDtA71F8jlrWmiYxG8C
	 wkVm2/BMChWsfRTcxfllAf7qwmBDcQBD2VhqSgy9wht+g/bRrUoYBssBfqYcuX1uxv
	 H6ZSNgxS/YbFQ==
Date: Mon, 14 Dec 2026 01:23:44 -0500
From: Konstantin Ryabitsev <mricon@kernel.org>
To: Daniel Wagner <wagi@kernel.org>
Cc: keys@linux.kernel.org
Subject: Re: wagi@monom.org
Message-ID: <20261214-dangerous-beautiful-jackal-660cee@toolbx>
References: <bc0229da-88cb-4716-a7d1-02641c2438cd@kernel.org>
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
In-Reply-To: <bc0229da-88cb-4716-a7d1-02641c2438cd@kernel.org>

On Sun, Dec 13, 2026 at 06:44:42PM +0100, Daniel Wagner wrote:
> -----BEGIN PGP PUBLIC KEY BLOCK-----

Updated, thanks!

-K
