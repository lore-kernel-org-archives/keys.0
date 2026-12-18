Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609702;
	b=Tppa8fvhfKS1cadYQY4HWtcLihQ4nljQWKxdYigQ78EoG4a3xfLxznrRZwrscoxxx9AI
	 PWJd7fXcCIK64tgNGYKZagXrQ4EdMtduXQyWvwUJd1bpap4J4Z62BOGtalAplCbGMhnnF
	 P3q8jnjLHJwJCwN9VcNmrZn/mkP0M9cJqKZ4uwH/vIisW0pV1u0VKaa2oJr9OjIC/lAa6
	 Q+DpWaZ+hoJFps5FckCUPRMkeQjWiIUu64U7Ek9Iags79nEMvcGOgTezEmJhpWDozulVV
	 C6p3QMrvVp3bctx12LB4IOCPR6QuFzXmkMdLXAGvBWB3fbSBphfC+X3QgDxlEXj1tNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609702;
	h=Received:Delivered-To:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=6zUyRGpj6XdbA15K/wuwe3XByb94C2qF4M47NbzjhlU=;
	b=5hsilQvJPiUrHDpzxUuIC84ukqmjXOups81NgHV5naW2nXaNd34r2m0ltEB75002sfJl
	 zQfpNwjAxxHg0iK/PJVdRv7sZ6nbKRYMIr+z+8PHzTtTQnYCkgYhUrBFxsor7vVGKiJYn
	 TDreg/Qdo7Kw9h7YjcjG/pZwXjDJ5Ewb6YSRG0Kbvlv8G6DRY9Ah/t/7y+Ij1J5TrOxs+
	 XmeBQNsKvyTMr2eaEMvwvcDTPSYiisrNoSNgwnQKcRO3nljGODUafTRMEqHGUZnXCQGc1
	 0045WLEd8Q55hmiPQQfRQdXe5Tmka36lpbunRR/Bsg7Uv6x94cey8wOHrFz5VvhTvqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZroZOjM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13BCC606A32D
	for <keys@linux.kernel.org>; Fri, 18 Dec 2026 16:01:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NZroZOjM
Received: by smtp.kernel.org (Postfix)
	id EEE541F000DD; Fri, 18 Dec 2026 16:01:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 877071F000DB;
	Fri, 18 Dec 2026 16:01:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797609701;
	bh=6zUyRGpj6XdbA15K/wuwe3XByb94C2qF4M47NbzjhlU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NZroZOjMTK4yCaW8iBZl10wSfmKQ8McBH/xvVdKlDwXonYjFbtA40i1Ot3xTiKa2i
	 ekQKb1yYw3xDdwiketufVlVtmbM3AFQLVBvM+0DE4uipxKszZnuIRgs9a37aOezrNT
	 qMHvFlqizPcyB6HTTpHG1xr7e4GjgrlUnU31QEzFcNeIoXZxzGQhPDjpUuFMk5wj9J
	 EivGwiZVX0Fr/S+OpbcQjWYtaTg8qVLWEP+SbqraG5qSoU7SjMOVBccY9ebyg+tkAL
	 nT4t5kafckbSTtxoBIyF+POwGkh1VQWgWM9N19FjYiO0wL+vQWKv4EnChvfQUv+TVr
	 XLFkAFqS5lqjQ==
Date: Fri, 18 Dec 2026 16:01:40 +0000
From: Konstantin Ryabitsev <mricon@kernel.org>
To: Greentime Hu <green.hu@gmail.com>
Cc: keys@kernel.org
Subject: Re: Update key for Greentime
Message-ID: <20261218-steadfast-alchemical-eel-9fa2de@toolbx>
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

Thanks, Greentime! I've imported the updated key, but both of its
subkeys are still bound with SHA-1, so kup uploads will still fail
after the switch to sq:

    [WEAK] Sub #1  SHA1                   0xF5611E2345A7C0ED
    [WEAK] Sub #2  SHA1 (back-sig SHA1)   0x77C1D25D1BD89C44

It looks like the subkey steps didn't make it into the key you
exported. Could you run the script again on the machine that has your
secret key, and run all the commands it prints, including the sq step?

    python3 rebind-modern-hash.py \
        --fpr 9CF2385977E6DDDF4D8A10C00B134119D94797F5

Once --verify shows [ OK ] for everything, please send the key to
keys@kernel.org again.

Thanks,
-K
