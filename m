Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802710;
	b=FkAGrf3bVOpRm7dVkgmlVoYCPmoz4ys+Lt/i9rV2P+QD7dk5kD3PSnmkgHEuLYml/4ft
	 oxk3QMC2Mwkxz2CrjasXwShh/pxBa2b7DThDzJKfeFG+PsDfEu0BL/5kksOKkZarotLHE
	 x72bGoh1FspT3P+RE3Sz/SnnKtmmYQ5Jhye7OEy+f7uUYCsZcyRDv/SppUWW7nTbE4h75
	 0Iyh62GdcIjiUn4UaE6pz8M83ceO28VSg/1B1GFYNdAH3EG2fs0oTBVswn0pQETGU+dPl
	 sA0wlFJ18DOA/2J9DCaetqJQi134kIlznqPZq5lV6Gj337FHako8/rsf/EFKloAqvuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=sHgaeITbneAL5RM3Ae28ql9zfqGutlnTwHrJcVHLIEQ=;
	b=W16HhWPRuCCrrUXQZnWF/jAOIfTcHZ0WMDFOfpfQzKGpE+PMInQbrIkbYhRQijf10Bnf
	 okH4JQBkvEtaYbvVT4ZFDmZ5sKxtvEl3uzxXJS7QS/K6McAm/ISS4BVyJoKFvD/FrqNyL
	 JS7LoJ3tET3WHynqIgYGOoA0m7JI59QmRN4oqN8Frec4NMW9i9dA2sX1dQihw0GUniIaP
	 +wljo+KCgFy8YhqfbH6N7DPz3ClNQzB1unLXKU67AOh8803CzPuBGQ7bvLaypGAP4Sj1A
	 3p5vwEM2f/SNXPQpUHh2NTuG2XHr9FMngRuyHHn7/UHMDuJczt6hEjeCtkcYyanji/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GmESfYa0;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A44E3606A32D
	for <ocfs2-devel@lists.linux.dev>; Wed,  9 Dec 2026 07:51:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A44E3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=GmESfYa0
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bb20f5e97aso65135a12.1
        for <ocfs2-devel@lists.linux.dev>; Tue, 08 Dec 2026 23:51:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796802708; x=1797407508; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sHgaeITbneAL5RM3Ae28ql9zfqGutlnTwHrJcVHLIEQ=;
        b=GmESfYa0zyxQweKLs3zmmJ+zHvxJZNjTlQ7KxjQdwz0vrlhwFC6VZzlO1LU3mN8HVd
         mZsN1QoroYl+BFQKjn6klR4nLybBvbZKMUEpjsxDo0Ln31om4bSUqZFlX8qIEfkegcFh
         MjHykNamYpCs5w+4xGoUdabnyB4zXI+mgLzjqwKqOLKnQdkCndBOnYmhfOTXRmW/VZPR
         JBish5lE3xDH/8jC3P91/D93AB0VwCCM3LGqn5Y9u3TFdA8xV/8WfPOVKQ2DthTHZAxP
         xnuMD7SRlZ9cervzqPdXBxu6AEowXx6rUnnEerWS2xbden3T75PoEEC+T7+rO3k+o2c5
         BcXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802708; x=1797407508;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sHgaeITbneAL5RM3Ae28ql9zfqGutlnTwHrJcVHLIEQ=;
        b=xaVNBZwXlniXyBJ5rHTmrwRXD5U9CUDW7hU8PKCABSU4uCZjh1nbxvw9iiFIQ0PaBv
         9cTBUoPk4wfDDPihnhCFQAxWqUBlNFq7uB1rSFhDhzGnNSnpInlcV15GlT+60GafjVJS
         CJY37WeoYaNh+Rxg+/dRhU8nKJPUeQOPmWdQuQ8LH3sQ/N37k2ByJYmsamCVk0qzfUsW
         8fUzBAorP7naICDgBLNd5yzIcf+PAq4OvdOEAF2oeS45onJsbvX3SWvKqeNQ+pnDGo2s
         okRj51kqESJ0+vUPuRl2adITxJ7EH/9xvqhm3fMnZM7cvejkVxQtWlOqHs9Q7xfnGhzl
         argQ==
X-Forwarded-Encrypted: i=1; AL+hErH/xwxYjMW5H0d9AmyTOkrCQYdfarPWJ9Ip0fB1iTFg5bY7vdihPb/KYZK8EoArZl3H3CaRDuvWO0xYZQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEdwAQfyWNAFdBc2uqrfYC+M5/ZMeu2fBhPuFuUBk6xn/iED+iO
	7wQTbhjJYn3C1ZHxuCBZTqVYkfDQJQLJL3yoSdRAmy1pVS4YLu/GVMmJ9wxtYYorPX3glrtAYRX
	UhYh7oUs=
X-Gm-Gg: AZFdTZfn9DGICasdIr3fhN8iJHYesR1azK3hn5aAZ7vnNoyG3HypI2VjT+dkyYEmmo+
	muZYS+XHQqvaqHOIOMKMgpU5H2tjPFqSFZqlZHhTnixef1eD9H//YzWaW5enOLEfEl5F5LTo6QL
	FLf/WhegL3YAlALyLkMMjkLPYvHAyOMkFgCJloPhkgxxtx58XMkqP2sx2Tj0su3z1fl2FhBAWBS
	ApNpdyUvIeuweB2j0jJPtBc/Sev7LgkZuMeWR7yuGLtqkTZA9eJDKejCiMbraSxpCwVzdbAYMXA
	tW+6Sj5I+Ea/WdIL8gqONemAeN9BB9CPcmFSeWfmbE8emkpKnaJ0WQttJ33pqTeSg13ooYZ4dIn
	GNMpj49SFd4CNlftBtW+xWiVwEfE5KLBMM4f0w1+pT8K7leBHmamw6FrYCNaB2m4CP7Mk2V/mTn
	3O67CpFn64M3yzCCpx6XbZNOUTLoAWI+KD1EsSsvSOQZhz+5Yo4EEKwyKFA2NHxXyQNm067i9lw
	J2C7C5Ze7JzqUU5y2dGpyL80x/iAaK8TRNCMSFJFWo2e1Uqn0d03ERuZ7FKI9glZNxUZqdkOyYd
	BA7hdAfPCo2mvTpJxohXd+EmmAfco/L9Fg==
X-Received: by 2002:a05:6402:a30b:b0:6b7:c8fb:53cc with SMTP id 4fb4d7f45d1cf-6be5d6788f8mr943119a12.1.1796802707984;
        Tue, 08 Dec 2026 23:51:47 -0800 (PST)
Received: from [10.202.112.30] ([202.127.77.110])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884242aebsm997457a91.0.2026.12.08.23.51.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 23:51:47 -0800 (PST)
Message-ID: <4debdc9b-b3ca-45ec-a0b8-cc43fe29d199@suse.com>
Date: Wed, 9 Dec 2026 15:51:43 +0800
X-Mailing-List: ocfs2-devel@lists.linux.dev
List-Id: <ocfs2-devel.lists.linux.dev>
List-Post: <mailto:ocfs2-devel@lists.linux.dev>
List-Help: <mailto:ocfs2-devel+help@lists.linux.dev>
List-Subscribe: <mailto:ocfs2-devel+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:ocfs2-devel+unsubscribe@lists.linux.dev>
List-Owner: <mailto:ocfs2-devel+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ocfs2: write out the folios zeroed for a direct write
To: Nico Schmidt <nico.schmidt@pegaprox.com>
Cc: mark@fasheh.com, jlbec@evilplan.org, joseph.qi@linux.alibaba.com,
 ocfs2-devel@lists.linux.dev
References: <20261208130948.644482-1-nico.schmidt@pegaprox.com>
 <5e2b431d-53e3-487f-9bf3-33b079aefa17@suse.com>
 <20261208151818.1285108-r-nico.schmidt@pegaprox.com>
From: Heming Zhao <heming.zhao@suse.com>
Content-Language: en-US
In-Reply-To: <20261208151818.1285108-r-nico.schmidt@pegaprox.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/8/26 23:18, Nico Schmidt wrote:
> On 12/8/26 21:48, Heming Zhao wrote:
>> The direct IO was migrated from buffer_head to iomap in patch set [1], and
>> the issue mentioned here was also fixed in patch 9/10 [2].
>>
>> [1]: https://lore.kernel.org/ocfs2-devel/20261205143959.704982-1-joseph.qi@linux.alibaba.com/
>> [2]: https://lore.kernel.org/ocfs2-devel/20261205143959.704982-10-joseph.qi@linux.alibaba.com/
> 
> Hi Heming,
> 
> thanks, yes. The commit message links 9/10 as well; this patch takes
> the same approach on the buffer_head path.

Oh, just notice the link.

> 
> It is meant for the kernels that still have that path: mainline until
> the iomap series is merged, and the stable trees, which will not get
> the conversion. The bug is in released kernels since v4.6, and we hit
> it as corrupted VM disk images on 7.0.y distribution kernels.
> 
> If you and Joseph prefer to fix mainline only through the iomap series,
> I can send this to stable@vger.kernel.org once 9/10 is in mainline,
> with its upstream commit noted and the difference explained, as
> Documentation/process/stable-kernel-rules.rst asks for. Which way do
> you prefer?
> 
> Thanks,
> Nico

I'd like to backport 9/10 to stable, as that keeps the delta between
mainline and stable minimal.

@Joseph
What's your opinion?

Thanks,
Heming

