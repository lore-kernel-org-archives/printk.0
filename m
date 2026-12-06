Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595466;
	b=RnU8IfEQ8yK+br30mXvhPX1KUToDjOpnk12u3Qt+J7xPKAG/7xLM5sTWO5onbvNhgOL2
	 rZFH2R/3L9VTDBOGZWdJYZw48/A/MODuKArL+pGpnFXQTJfuL3aoO6D5v6B0tqNCZwLOJ
	 qGJeoBBLYHpoKDlYix4Tb1nUt840G2D2qkakIviyuPqJ/076uyHZuB4WcEJSaBtqPi6q9
	 Px4kQC3keYEDq1a5lCq6/YBkBWNH7u8AbMvKMcjGU6sq6B724SIwkujFCissnhNZ8Enz3
	 Lqsw0JOBojpN+d++PIiE0XmUkkGVOh859QdMPtKeT6GXaEEcOUon8Psiotk0QkPXAvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=95cigT40fEMetCyoXNVpWJlOPSZJ8lz4G0lP42vh9jU=;
	b=M1rLIcylmaHwjKYY/pIRHfy+scnvk7a1HwDfo1hkDwxqV/jC8rmPdTe/TMq3lqpQGwv/
	 x+LPnBP6S9BNN4DYvSXxI9mVQNBCW8Rg1nQ110vCGkE0VHmtM2C0ISzM9jYz5uOm3ZgAz
	 4l484nRtsG10AjPVotWO9Zc9yhnnnayVdQi/NeAQcuozEzV4pCaZUyV8Lwq3/wZoahRYZ
	 y6y0QAlsmPiyNNeSBzc89K/x0yGHne7SiRtmLyywnPJlsc0iCdQhwX/knUMafOuhfWtJU
	 KAK3R197K96f9If/qR1RAN0NgehecF3wpnbb4JFgNkBUR7aVAxN89ceI7XIT72o/6eQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=CW5D4F4T;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4727A606A338
	for <printk@lists.linux.dev>; Sun,  6 Dec 2026 22:17:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4727A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=CW5D4F4T
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b3402105b9so16934687b3.0
        for <printk@lists.linux.dev>; Sun, 06 Dec 2026 14:17:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796595465; x=1797200265; darn=lists.linux.dev;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=95cigT40fEMetCyoXNVpWJlOPSZJ8lz4G0lP42vh9jU=;
        b=CW5D4F4TRm+R4YZVYMw7LUKO1VyQmFUOjpcjkqc9cMpjD2qLQOiy6tPSC9aVzrAl0A
         VEbewzesxIQYu4tmaFC5Ojs5FOabFNzvWc//dkUzVmHawsnWivzUVOseLr8kQlOLZM3o
         ZHuVP4cANZ96C3Ds8wQhfNVSbhiNq0SWHUtWg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796595465; x=1797200265;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=95cigT40fEMetCyoXNVpWJlOPSZJ8lz4G0lP42vh9jU=;
        b=pQmNELtCxreKVj30rWjMIwVUGWSHsX02nAM++yhSv9uTmrbWnEasMBRaVbk+2tQvn/
         CuZRKudWgcbwrKhQTLOu7Fi81HkeeD1cVlIPJJzYX9yW79PbGlrAr8ozhYKZ0TQ4hW12
         7GQQPhwCI9ZIcQFq7/FmS/SZU6UMgEnfdmMdpUbOioq17dCRTTBvhuPVoDJoycYaBYtw
         zoNulPfanQJv/p1FZcGfInE7Z+/iCOqFDvOdl94moL6TG+u4XjmD8yTlmAKcUitIlwlp
         tasSTPjSoIIgRC0gN4hBIrz9hnhYEVMiieorEOXSsge1PDt1AlyOvecB8kwGFNLip2w6
         e3Aw==
X-Forwarded-Encrypted: i=1; AL+hErF84E0XjSHqTKVmbUeLy3mCg7ePOkh970W28oOcbYk4dCLLiq+28/3WKWcIRrsMur4U8ZUjhbM=@lists.linux.dev
X-Gm-Message-State: AB4q+uFfIVmeGZgT4Z3WbqxtMN3bHlTrUgqoVw6qbrY9DgwScjJgriFh
	s+5qHwpQO6NXujRaCu7SFeu68T4FdJQX8ffE8poMzCqYUyxyr9ElUAL6ful23s1ftXWAhkNPXcY
	/22ngsTWATeTDvWQ=
X-Gm-Gg: AZFdTZc/rPDfAilnA/Rh3as6XMwkuVXqZ5RcvT+X5e4KeCz5VqMV9cnvf5pOxj8i8hv
	tNtymIXchHeQw2Q1Vr3sp+cTAOpbJE7Yqd2mGd4WtItiG/FSwSnSFxWaPsC2AeFPQG0cqcRYDdk
	LSQL+nQ0VU15NBIojT/7BMw0EYydNnl+NJor9AeoIVw17vjkp25S5r04uGPv0BV/+Fq6ksRL8RI
	eq/mjBmQ4yXFwXRG8oznHEE9MzfHoIm+AFc7uUkAfnsPcMIsrvegqW1F1aol7yJ7IV4JBeAu73D
	ow0XLMnngPBaBDiDLIMYinXs17mhtH7aB59BDdTRLqs+1MlbiW0ap1SVxIKbdh1ZPdy1++jEf+G
	NmNtxu82pVOyvlNIk1zAee7hNky8IOieiEuETO0MogQ+oi8EekH5Jsh7UID4uQPOj9V2f9AdHZS
	3Z2KkFNp29jdWBY9oMCPE33U/v3a20OBP9PPFxjWBHJTnxqQJktHIl89jm+VE7KWqDiYMUMod8j
	chfzNj+6wzwsvFOK2oeIJURI2gEs2uv7AXTLRUzDc6JzjDuD81ETDlo253fNTM1C2iRzcnhQY1I
	QUsa8tBP28We3ysT2FOIPGa+v5AHYEmQGmFWRP3iS+AfmrjgvRZLT5mM3oDsferP60ad1jKbHxT
	9lY7DW7dRasYO8lxQenMVpDjEtrGTgwnu37PxexTze4A6MxDA7B6d7F0y63eK8WebfszyZ7QT9K
	52ve155BvxNxEcC7BGdlFhf5dbKd2QdpScg4bfQL66cfp0xaYMBRfCnul6B6kiVIw3uUCcmdC5b
	nxPl3Vknrlgzdbchqpi5a0=
X-Received: by 2002:a05:690c:b05:b0:8ac:8a2a:c387 with SMTP id 00721157ae682-8b660d824bemr30138897b3.66.1796595465413;
        Sun, 06 Dec 2026 14:17:45 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660868790sm37823917b3.13.2026.12.06.14.17.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:17:43 -0800 (PST)
Date: Sun, 06 Dec 2026 14:17:42 -0800
From: Chris Down <chris@chrisdown.name>
To: sashiko-bot@kernel.org
Cc: Breno Leitao <leitao@debian.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>,
	Gustavo Luiz Duarte <gustavold@gmail.com>, pmladek@suse.com,
	john.ogness@linutronix.de, printk@lists.linux.dev, kernel-team@meta.com
Subject: Re: [PATCH 1/2] netconsole: give the console of each target a unique
	name
In-Reply-To: <sashiko-outbox-251869@kernel.org>
References: <cover.1796410817.git.chris@chrisdown.name>
	<17873a1a6af2e6523697df22d83bb0a25b5298bc.1796410817.git.chris@chrisdown.name>
	<sashiko-outbox-251869@kernel.org>
Message-ID: <axXfBqsXaCCmucqM@chrisdown.name>
X-Mailing-List: printk@lists.linux.dev
List-Id: <printk.lists.linux.dev>
List-Post: <mailto:printk@lists.linux.dev>
List-Help: <mailto:printk+help@lists.linux.dev>
List-Subscribe: <mailto:printk+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:printk+unsubscribe@lists.linux.dev>
List-Owner: <mailto:printk+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

sashiko-bot@kernel.org writes:
>Once all 65,536 short values are occupied, the next mkdir loops forever in
>netconsole_free_console_index() while holding target_list_lock with IRQs
>disabled, causing a CPU hard lockup.

Well, it's not exactly "realistic" let's say, but it's certainly possible
:-)

I'll fix this in v2 then.
