Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=3; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796575543;
	b=0QsypufkDV4DVs3N6kEDmGOjI/yaH7V5ptOiDR5mbqTeoSIlyFlHfiVpKvuAv+L1XGQS
	 0tdDop+tDxZiSwzTPMuErVnr0JPnjFYFvP8WCq6AXoakbXVtRJDWma1ed5o9E+EbKahdZ
	 PW3HmsPGF1f1NpuArmlAZ4/guxia/rOszgDE4fY2f4uYpcHw7HAeiG/lclNUTkiAmde32
	 jHwV3mwoUL025MyX9ixXAxDKrB3xWAEyNEKSuUc/kbvdvaXQlsvylhVr0KhCa0AmdsGVQ
	 aA7FbS3JJkJbecrICe4q6J9C21UnNNT1mnFKQ0CMu+dp2/zAMiiifALyjFeRxQf4abA==
ARC-Message-Signature: i=3; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575543;
	h=Received:Delivered-To:Received:DMARC-Filter:Received:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=pqd12xxNxY7claF6b9pUVodDjPhpXQmKxMttw5XDNWw=;
	b=45ECRGBvpHsB7p4Qk5QK3T9Q7lyDFN1UatdQHhJNtWP/36tzXpLiKQMxdGedEj7pUDEa
	 UMI01zFnqhOH5YGl9ikpi230HtgpoxBjyRp8DBQKo4nTeYDX8TlCFSGE0j7vOjC4fwkpj
	 GNmrTsie5Idgrk9ZizcxUoSx+QJRO1wTktHZ8Z0NKUD6QQ/58YL8Z84GejajhABMD0O/k
	 b3IQu7JCdvH4OXLjYkxcrkPAgL0x5FXSjWGArn0PbYFIiCQSCeClK2z1ppZD7+E8c9+EJ
	 2MbnLyQn2j94f8yavhkOwhshqg/LUJbgFfo77gMBBWbpGM+17XVKI00mDV+u7XElaQQ==
ARC-Authentication-Results: i=3; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=cAFvUQ6m;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5132606A326
	for <keys@linux.kernel.org>; Sun,  6 Dec 2026 16:45:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=cAFvUQ6m
Received: by smtp.kernel.org (Postfix)
	id 7CDB31F00A07; Sun,  6 Dec 2026 16:45:42 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
ARC-Seal: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=pass;
	t=1796575542;
	b=sJsTdebljJZXgUurvUlVzHfbqwwN9UMABYNm8UG0T6Tmy5QBcfkRmrS0h89QiTxNVD2n
	 k3kCMjNxQSewHXTAvCht4OInlwoK7xvV67PXezyHUlRc8begCttWXik3vt1ZmBtBFlZDK
	 SJcxWvsnnuiz4SVozf3/MjVoOiFDentCjJTnzXZjG8CwDNFH87BQEE3z+5WpHNdDpMRBf
	 CF6Ursgi2car/bNeXnlh0r5BxQqQfyGxiPzHvoMHRYWr7sf3Kcvn9xh1yquwlWfrQ86Dh
	 n3q4z50jfEaHv2L9wB8O7TGyDT8B6BRm/6Vn3Qh6mvTyxVo93KJI0Joc930oQnUgjDw==
ARC-Message-Signature: i=2; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796575542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=pqd12xxNxY7claF6b9pUVodDjPhpXQmKxMttw5XDNWw=;
	b=sP1/ahf6iHroG+ulVu2GscET0fAJkgww0Sdlko9bcP5RXQNv6FjJK3nByh4jCGSo0nKr
	 Tj0P5bC7BH3PrsHVAJbslYaNTqygjSGDMzcFFCscxBDsoFznFuJKDbkRi1klW+VboGeJZ
	 9UoxWEsMnUgXeYiZPndrgsvBBBR0r4qmDZGOuMXLs5Dqqyys3Uz9e+/Uxowf2n5dZ9Rgg
	 hfAefFZpUZD4iWmbfc8ghUtY3UzxT7o4C7kIWg7wcNBLE+Aya6zrPF4TDxwWMjC7X3YuZ
	 BPbGOdbjZ4oAKevG8cY9TbEuRamRvsUI9RbUdqmtkszMBqupwJQLhwSRGlq7Iv81KhQ==
ARC-Authentication-Results: i=2; smtp.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=cAFvUQ6m;
	dmarc=pass header.from=linuxfoundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D08BB1F0092B
	for <keys@kernel.org>; Sun,  6 Dec 2026 16:45:40 +0000 (UTC)
Authentication-Results: smtp.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=google header.b=cAFvUQ6m
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.kernel.org D08BB1F0092B
Authentication-Results: smtp.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=linuxfoundation.org
Authentication-Results: smtp.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-6ddef424972so2219049eaf.3
        for <keys@kernel.org>; Sun, 06 Dec 2026 08:45:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796575539; cv=none;
        d=google.com; s=arc-20260327;
        b=M1OHMW3xw8Sg3PXFuV45FSF8mLVKtDglweTZ+ZsFtW9AQqCKs2Jq9/+e8AvzyQ9L5K
         znLY07r4uW8UCv9Wr6t1b2Dfvd2dwX3l6y8GUlYIWvbXyi49Iurv6jIdxkMjgyh2COj1
         MWxeknIYfETwdPk9BDUulndUvZJ4su9rupXZGUhFo1OmThyX1+/XSUlmX1EhpwokF0sw
         XIxSLIq3iEcrgenHqiw0JLpsZAyCACiBiVLfkgktZlmhtSnrpNHr+Tk1frzlmWwltMzf
         4+BsThg2pFI+jFHM2AbSYiCUXmBmK4FHTyIcOPbYdZvmAIrA/j/95BdGemkCMpjrLTwK
         jvXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=pqd12xxNxY7claF6b9pUVodDjPhpXQmKxMttw5XDNWw=;
        fh=40dKOldKdDK/F3WWJ7uD7OCiZG4itf6BMRJ+EwMx7ec=;
        b=GWeeiFxQQ3HCAmlUhg26RlD1eRWdnb5gBzJBCRGkApN7VUOWO//zF6a67DWpkr0um9
         j6EzOaH1VAUJAvK2gav+zWHVcLv801iXx62cRT7+19HcwrY6yc0YdS2Bml24Bcw2dPM1
         +aWz5J4peZOVvsHRsBRU0E/bcGsNfd7fKw6WdA7ZKO/kGICwELZ/Nki8mpubPI8uB0ud
         ZlR1fDRtDB9fpvaYtvV+M8wBVFpGNPiNztFWHif1Fg9zavi3m5US2u0tyceSYyR0YW7b
         2DaPAQDE69w8PhMDQwh4ilfLJvWKdHgBfs65hqGnS9EHqXO7Tj9QbIC3vdEz0V2o9zf8
         dLyA==;
        darn=kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796575539; x=1797180339; darn=kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pqd12xxNxY7claF6b9pUVodDjPhpXQmKxMttw5XDNWw=;
        b=cAFvUQ6m1jC6ONUWn8QjDnEXfjteyU6APM52WaKYGKOsKEy+s4ZvqmouzPekmtV7cy
         zmiptMammmbBZOd8gMrbPmkBXbRfiHAUvBIL8ubc1z7DP8U/aPeUv0ZChxNp+iNlKcfo
         MExslH14nvfO4hbkXRbZzhN+H8UB9jHu4iT5g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575539; x=1797180339;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pqd12xxNxY7claF6b9pUVodDjPhpXQmKxMttw5XDNWw=;
        b=ySUEoibiP47F/JDkXAvOxaqKEmVOxrZl4SvuaPamqEpsCHa1uqnKhj9wDxcI60oF4g
         BiSr/SRHQDCrO32FZxR9t2uD8WxHns3ttZfAp8DTockgtmclrJmA6EHhtjWpgEJc5ksl
         IO25vbb+sY11qdyj3BnuZA/0tGb7ncPyqHn0z4fR+H9Z0WDK+UxJFU61xiOz8YOubVRi
         YMCxom6PUJDMB00/tv9ayZMuj1a8af7hnI4yyqT3YlQZW9y12uHJrLoIWPyJnmmP/tas
         XZsKMem/a5LzyiXfR1MI5vWpOF1OJKDFFLVQLaID7zGgG7ayi/+xapIcUYpUD+f/j5V3
         O9JQ==
X-Gm-Message-State: APuU4Z9tJ4uwBq08sC9DsJxFbRp0uOziEn7R9pJPfPaYPzajSjdILOi+
	Lr3+QdDD0WLea1aC8XxuFFdxGbgKf5BPq6sZuiqkH4n4oturN9jiB0VJyoQrBllsVvYLi4XdXyP
	63eXZL18VKpCtEwg5RR8/hatKWcrzmWE8dOsA4bPTOZoTcL/qbOJioynk8w==
X-Gm-Gg: AZFdTZcxkJxWryFrVkH4OMxwW3qQjqRdbfGuY+Bfwj6Y3AUwLXA3muqCESHFmWT9yC4
	j0eZ58cqjG9PEjnsbrngYgQPaEVvvO38KnvMZcg4gnixU6MvHKgiG784axPH4zaIjOi1kr+awCY
	jqKHL/m75BY+a7aNNUGbV5AFXhgI421/r/yfWMAc4Qa21NcIwzI7pS51dlVefu1TWeHSVtN6pcV
	xvGX+BHz2PItl+yoM+lxBMhs0d6m6Wx1Y1bu7cJSV7gebB1EQKlcaJMNiErtQgz77lWsezL2OQx
	XIXwhimB1Wv81mXgNd83qgkabJoFc9fYkiM2iTskU5kXxdQEbc27sBPaFzxOX8HWFAu1jgbHVp7
	W4VsNxvCVvx26gbmqSXNR+Td18H13BOlR91SXppEgJTcVpgmnxJcXXcLCwKoIZaVg055hTopMKW
	VcKyjmuqSg+SXSoJwww7cujQJ8G0UBIgzTzmcgoq8PXweeeAqD
X-Received: by 2002:a05:6820:a70a:20b0:6b7:8415:d780 with SMTP id
 006d021491bc7-71bf2088ac8mr4525267eaf.43.1796575539697; Sun, 06 Dec 2026
 08:45:39 -0800 (PST)
X-Mailing-List: keys@linux.kernel.org
List-Id: <keys.linux.kernel.org>
List-Post: <mailto:keys@linux.kernel.org>
List-Help: <mailto:keys+help@linux.kernel.org>
List-Subscribe: <mailto:keys+subscribe@linux.kernel.org>
List-Unsubscribe: <mailto:keys+unsubscribe@linux.kernel.org>
List-Owner: <mailto:keys+owner@linux.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179648011309.2238928.1711001682687331973@kernel.org> <axUlMixeFvNlxft9@gractus.seuss>
In-Reply-To: <axUlMixeFvNlxft9@gractus.seuss>
From: Konstantin Ryabitsev <konstantin@linuxfoundation.org>
Date: Sun, 6 Dec 2026 11:45:28 -0500
X-Gm-Features: Aa3M54qQYxiAhvWWB_f8ZUrAOyYkSB5vk-VOAq5nNx6RI6HL9xA3gnbec7Qqcl0
Message-ID: <CAMwyc-RCNPQaNh_skiou0Xpngys_fvS5QtNj5xHzOYcN=EoJzQ@mail.gmail.com>
Subject: Re: Your OpenPGP key FC2A7DC16C4E2157 expires on 2027-01-04
To: David Gibson <dwg@kernel.org>
Cc: keys@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 6 Dec 2026 at 11:26, David Gibson <dwg@kernel.org> wrote:
> > When you are done, reply to this message with your updated public key
> > attached. You can export it with:
>
> Done.

Updated, thanks!

-K
