-- Local development seed data for SecureFlow
-- Idempotent: safe to run via `supabase db reset` or multiple times.

-- Sample notifications across all supported types: milestone, dispute, escrow, application
insert into public.notifications (id, wallet_address, type, title, message, read_at, action_url, data, created_at)
values
  (
    '11111111-1111-4111-8111-111111111101',
    'GAAZI4TCR3TY5OJHCTJC2A4QSY6CJWJH5IAJTGKIN2ER7LBNVKOCCWN7',
    'escrow',
    'Escrow Funded',
    'Escrow #1 has been funded with 1,500 XLM.',
    null,
    '/escrows/1',
    '{"escrowId": "1", "amount": "1500", "asset": "XLM"}'::jsonb,
    now() - interval '3 hours'
  ),
  (
    '11111111-1111-4111-8111-111111111102',
    'GAAZI4TCR3TY5OJHCTJC2A4QSY6CJWJH5IAJTGKIN2ER7LBNVKOCCWN7',
    'application',
    'New Freelancer Application',
    'A freelancer applied to your Soroban Smart Contract Audit job.',
    null,
    '/jobs/1',
    '{"jobId": "1", "applicant": "GB7TAYRUZGE6TVT7NHP5SMIZRNQA6PLM423EYISAOAP3MKYIQMVYP2JO"}'::jsonb,
    now() - interval '2 hours'
  ),
  (
    '11111111-1111-4111-8111-111111111103',
    'GB7TAYRUZGE6TVT7NHP5SMIZRNQA6PLM423EYISAOAP3MKYIQMVYP2JO',
    'milestone',
    'Milestone Approved',
    'Milestone 1 ("Architecture & Spec") was approved and released.',
    now() - interval '1 hour',
    '/escrows/1',
    '{"escrowId": "1", "milestoneIndex": 0}'::jsonb,
    now() - interval '90 minutes'
  ),
  (
    '11111111-1111-4111-8111-111111111104',
    'GCEZWKCA5VLDNRLN3RPRJMRZOX3Z6G5CHCGSNFHEYVXM3XOJMDS674JZ',
    'dispute',
    'Dispute Opened',
    'A dispute was opened on Escrow #2 and is awaiting arbiter review.',
    null,
    '/disputes/2',
    '{"escrowId": "2"}'::jsonb,
    now() - interval '30 minutes'
  )
on conflict (id) do nothing;

-- Sample direct messages (conversation_id is alphabetically sorted addresses joined by ':')
insert into public.messages (id, conversation_id, sender_address, recipient_address, content, read_at, created_at)
values
  (
    '22222222-2222-4222-8222-222222222201',
    'GAAZI4TCR3TY5OJHCTJC2A4QSY6CJWJH5IAJTGKIN2ER7LBNVKOCCWN7:GB7TAYRUZGE6TVT7NHP5SMIZRNQA6PLM423EYISAOAP3MKYIQMVYP2JO',
    'GAAZI4TCR3TY5OJHCTJC2A4QSY6CJWJH5IAJTGKIN2ER7LBNVKOCCWN7',
    'GB7TAYRUZGE6TVT7NHP5SMIZRNQA6PLM423EYISAOAP3MKYIQMVYP2JO',
    'Hi! Thanks for applying to the Soroban audit escrow. Can you share your timeline for Milestone 1?',
    now() - interval '2 hours',
    now() - interval '130 minutes'
  ),
  (
    '22222222-2222-4222-8222-222222222202',
    'GAAZI4TCR3TY5OJHCTJC2A4QSY6CJWJH5IAJTGKIN2ER7LBNVKOCCWN7:GB7TAYRUZGE6TVT7NHP5SMIZRNQA6PLM423EYISAOAP3MKYIQMVYP2JO',
    'GB7TAYRUZGE6TVT7NHP5SMIZRNQA6PLM423EYISAOAP3MKYIQMVYP2JO',
    'GAAZI4TCR3TY5OJHCTJC2A4QSY6CJWJH5IAJTGKIN2ER7LBNVKOCCWN7',
    'Sure! I have uploaded the initial architecture checklist and can deliver the full report by Friday.',
    null,
    now() - interval '45 minutes'
  ),
  (
    '22222222-2222-4222-8222-222222222203',
    'GAAZI4TCR3TY5OJHCTJC2A4QSY6CJWJH5IAJTGKIN2ER7LBNVKOCCWN7:GCEZWKCA5VLDNRLN3RPRJMRZOX3Z6G5CHCGSNFHEYVXM3XOJMDS674JZ',
    'GCEZWKCA5VLDNRLN3RPRJMRZOX3Z6G5CHCGSNFHEYVXM3XOJMDS674JZ',
    'GAAZI4TCR3TY5OJHCTJC2A4QSY6CJWJH5IAJTGKIN2ER7LBNVKOCCWN7',
    'Hello, I submitted the deliverable for Milestone 2. Let me know if you need any revisions.',
    null,
    now() - interval '15 minutes'
  )
on conflict (id) do nothing;
