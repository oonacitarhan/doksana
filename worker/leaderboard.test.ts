import {it,expect} from 'vitest'
import {parseLeaderboard,parseMyRank,parseProfile} from '../shared/leaderboard'
it('kamu sıralaması yalnız görünür alanları alır ve 1,1,3 bütünlüğünü denetler',()=>{
  const board={available:true,ready:true,play_date:'2026-11-06',server_now:'2026-11-06T10:00:00Z',total_players:3,
    entries:[{rank:1,nickname:'Ada',total_points:500,user_id:'SECRET'},{rank:1,nickname:'Bora',total_points:500},{rank:3,nickname:'Cem',total_points:400}]}
  expect(JSON.stringify(parseLeaderboard(board))).not.toContain('SECRET')
  expect(()=>parseLeaderboard({...board,entries:[...board.entries.slice(0,2),{...board.entries[2],rank:2}]})).toThrow()
  expect(()=>parseLeaderboard({...board,entries:board.entries.slice(0,2)})).toThrow()
  expect(parseLeaderboard({available:false,reason:'demo',play_date:board.play_date,server_now:board.server_now})).toMatchObject({available:false,reason:'demo'})
})
it('özel satır ve profil e-posta veya kimlik taşımaz; geçersiz durum reddedilir',()=>{
  expect(parseProfile({nickname:null,current_streak:2,best_streak:4,email:'SECRET'})).toEqual({nickname:null,current_streak:2,best_streak:4})
  expect(parseMyRank({eligible:true,play_date:'2026-11-06',rank:51,nickname:'Ada_1',total_points:20,player_id:'SECRET'})).toEqual({eligible:true,play_date:'2026-11-06',rank:51,nickname:'Ada_1',total_points:20})
  expect(()=>parseProfile({nickname:'a'.repeat(100),current_streak:0,best_streak:0})).toThrow()
  expect(()=>parseProfile({nickname:null,current_streak:5,best_streak:3})).toThrow()
  expect(()=>parseMyRank({eligible:false,play_date:'2026-11-06',reason:'SECRET'})).toThrow()
})
