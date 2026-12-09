package game.mvc
{
   import game.DealDataAvaliableProxy;
   import game.chapter.TownInCommand;
   import game.modules.CommonCommand;
   import game.modules.CommonProxy;
   import game.modules.ModuleMutexCommand;
   import game.modules.StartUpCommand;
   import game.modules.TipsMediator;
   import game.modules.activityCopy.ActivityCopyCheckTimesOverCommand;
   import game.modules.allblue.AllBlueNoticeMediator;
   import game.modules.allblue.AllBlueNoticeProxy;
   import game.modules.arena.ArenaNoticeMediator;
   import game.modules.arena.ArenaNoticeProxy;
   import game.modules.bag.commond.SellItemCommand;
   import game.modules.bag.commond.UseItemCommand;
   import game.modules.bag.proxy.BagProxy;
   import game.modules.bag.proxy.UseItemProxy;
   import game.modules.battle.commands.BattleCommand;
   import game.modules.battle.commands.PlayBattleInNewPage;
   import game.modules.battle.commands.PlayBattleRecordCommand;
   import game.modules.battle.commands.PlayCardBattleRecordCommand;
   import game.modules.battle.commands.TeamWarCommand;
   import game.modules.battle.commands.TeamWarSingleBattleDataCompleteCommand;
   import game.modules.battle.proxy.BattleRecordPlayProxy;
   import game.modules.battle.proxy.TeamWarPreloadProxy;
   import game.modules.chat.proxy.MsgReceiveCollProxy;
   import game.modules.composeItem.commands.ItemComposeCommand;
   import game.modules.createRole.CreateRoleProxy;
   import game.modules.createRole.LoginCommand;
   import game.modules.createRole.SelectRoleCommand;
   import game.modules.createRole.UserLoginCommand;
   import game.modules.effect.ShowEffectCommand;
   import game.modules.friend.commands.FriendCommand;
   import game.modules.friend.proxys.FriendProxy;
   import game.modules.guide.mediators.GuideMediator;
   import game.modules.guildClub.view.ClubMediator;
   import game.modules.hero.HeroDataProxy;
   import game.modules.hero.HeroInfoProxy;
   import game.modules.hero.HeroRebirthCommand;
   import game.modules.mail.mediator.SendMailMediator;
   import game.modules.mail.proxys.MailProxy;
   import game.modules.mainUI.command.CompensateCommand;
   import game.modules.mainUI.proxy.CompensateProxy;
   import game.modules.npcTreasureBoat.NpcTreasureProxy;
   import game.modules.onhook.command.CopyOnHookReCommand;
   import game.modules.onhook.proxy.CopyOnHookProxy;
   import game.modules.otherUser.OtherUserInfoCommand;
   import game.modules.otherUser.OtherUserInfoProxy;
   import game.modules.research.command.ResearchCommand;
   import game.modules.research.proxy.ResearchProxy;
   import game.modules.seeObjectInfo.command.GetOtherGuildInfoCommand;
   import game.modules.seeObjectInfo.command.GetOtherUserInfoCommand;
   import game.modules.serviceChallenge.ServiceWarUpdateFightInfoCommand;
   import game.modules.serviceChallenge.ServiceWarUpdateFightInfoProxy;
   import game.modules.setUpGoldNotice.commands.SetCostNoticeCommand;
   import game.modules.setUpGoldNotice.proxy.SetCostNoticeProxy;
   import game.modules.ship.EnterBoatCommand;
   import game.modules.ship.OpenBuildingListCommand;
   import game.modules.ship.proxy.ShipProxy;
   import game.modules.shopBuy.ShopBuyCommand;
   import game.modules.speedCD.BattleCDCommand;
   import game.modules.speedCD.BoatKitchenCommand;
   import game.modules.speedCD.BuildingListCDCommand;
   import game.modules.speedCD.SailingCDCommand;
   import game.modules.speedCD.StrengthCDCommand;
   import game.modules.speedCD.TrainHeroCDCommand;
   import game.modules.store.commands.PopUpStoreCommand;
   import game.modules.store.proxys.StoreProxy;
   import game.modules.task.NPCTaskMediator;
   import game.modules.task.commands.TaskCommand;
   import game.modules.task.proxys.TaskProxy;
   import game.modules.union.commands.UnionCommand;
   import game.modules.user.command.CloseHeroPreciouseInheritModuleCommand;
   import game.modules.user.command.EquipNewSkillCommand;
   import game.modules.user.command.HeroTranferCommand;
   import game.modules.user.command.LeanNewSkillCommand;
   import game.modules.user.command.ManlyHeroModuleCommand;
   import game.modules.user.command.ManlyTwoHeroWindowCommand;
   import game.modules.user.command.OpenHeroPreciouseInheritModuleCommand;
   import game.modules.user.command.OpenHeroSoulTransferModuleCommand;
   import game.modules.user.command.PlayAutoLoadSwfAnimationCommand;
   import game.modules.user.command.SendAllGiftToHeroCommand;
   import game.modules.user.command.SendGoldToHeroCommand;
   import game.modules.user.command.SendItemToHeroCommand;
   import game.modules.user.command.SendShowDressCommand;
   import game.modules.user.command.ShowAllGiftWindowCommand;
   import game.modules.user.command.ShowHeroEquipItemPropertyChangeCommand;
   import game.modules.user.command.ShowSendGiftPopUpWindow;
   import game.modules.user.command.UseNameOrIDGetInfoCommand;
   import game.modules.user.command.showExtendsHeroesMaxNumWindow;
   import game.modules.user.control.DevilFruitCommand;
   import game.modules.user.control.EquipItemCommand;
   import game.modules.user.control.PillExpCommand;
   import game.modules.user.mediator.HeroesPropertyMediator;
   import game.modules.user.model.HeroEquipItemProxy;
   import game.modules.vassal.commands.ConquerCommand;
   import game.modules.vassal.proxy.ConquerVassalProxy;
   import game.modules.wallow.PreventWallowMediator;
   import game.modules.world.commands.WorldMapCommand;
   import game.modules.world.proxys.WorldProxy;
   import game.soundPlay.SoundPlayMediator;
   import mmo.ui.control.itemEffect.ItemEffectMediator;
   import mmo.ui.control.textTips.ImgAndTextTipsMediator;
   import mmo.ui.control.textTips.TextTipsMediator;
   import org.puremvc.as3.patterns.facade.Facade;
   
   public class AppFacade extends Facade
   {
      
      private static var _instance:AppFacade;
      
      public function AppFacade()
      {
         super();
      }
      
      public static function get instance() : AppFacade
      {
         return _instance = _instance || new AppFacade();
      }
      
      public function startUp(param1:Object) : void
      {
         this.registerCommand(NoticeConst.START_UP,StartUpCommand);
         registerCommand(NoticeConst.POPUP_STORE,PopUpStoreCommand);
         this.registerMultiCommand(BattleCommand,NoticeConst.ENTER_BATTLE,NoticeConst.BATTLE_SOURCE_LOADER_ERROR,NoticeConst.BATTLE_ANIMATION_CACHE_END);
         this.registerMultiCommand(TeamWarCommand,NoticeConst.ENTER_TEAM_WAR,NoticeConst.TEAM_WAR_PRELOAD_SOURCE_LOADER_ERROR);
         registerCommand(NoticeConst.PLAY_BATTLE_IN_NEWPAGE,PlayBattleInNewPage);
         this.registerMultiCommand(TaskCommand,NoticeConst.CS_CLICKNPC,NoticeConst.CS_ACCEPTTASK,NoticeConst.CS_FINISHTASK,NoticeConst.CS_ABORTTASK);
         this.registerMultiCommand(WorldMapCommand,NoticeConst.ENTER_WORLDRES,NoticeConst.CS_PORT_SHIPLISTFORME,NoticeConst.ENTER_SEAPORT,NoticeConst.ENTER_WORLDMAP,NoticeConst.CS_PORT_RESOURCELIST,NoticeConst.CS_PORT_SHIPLIST,NoticeConst.CS_PORT_MOVEINPORT,NoticeConst.ENTER_SEAPORTFORSELF,NoticeConst.CS_CITY_MOVEINTOWN,NoticeConst.CS_PORT_LOOKSHIP,NoticeConst.CS_USER_UPDATEMSG,NoticeConst.CS_PORT_LOOKKITCHENINFO,NoticeConst.CS_PORT_LOOKORDERIFNO,NoticeConst.CS_PORT_CLEARORDERCD,NoticeConst.CS_PORT_PLACEORDER,NoticeConst.CS_MAP_MAPINFO,NoticeConst.CS_PORT_RESGIVEUP,NoticeConst.CS_PORT_RESSIGNUP,NoticeConst.CS_WORLD_SETGROUP,NoticeConst.CS_WORLD_GETENEMIESDEFATNUM,NoticeConst.CS_PORT_GETCURPORT,NoticeConst.CS_PORT_ATTACK,NoticeConst.CS_PORT_ATTACKRESOURCE,NoticeConst.CS_PORT_SELFRESOURCEINFO,NoticeConst.CS_PORT_GIVENUPRESOURCE,NoticeConst.ENTER_WORLDRES_SELF,NoticeConst.ENTER_PORT_SELF,NoticeConst.CS_PORT_EXCAVATERESOURCE,NoticeConst.CS_PORT_PLUNDERRESOURCE,NoticeConst.CS_PORT_GETPLUNDERINFO,NoticeConst
         .CS_PORT_RESETPLUNDERCDBYGOLD,NoticeConst.CS_ATTACKPORT_OCCUPY);
         this.registerMultiCommand(ResearchCommand,NoticeConst.CS_SCITECH_CLEARCDTIMEBYGOLD,NoticeConst.CS_SCITECH_GETALLSCITECHLV,NoticeConst.CS_SCITECH_GETCDENDTIME,NoticeConst.CS_SCITECH_PLUSSCITECHLV,NoticeConst.CS_SCITECH_OPENCREDITMODE);
         this.registerMultiCommand(EquipItemCommand,NoticeConst.CS_REQUEST_EQUIP_DRESS,NoticeConst.CS_REQUEST_UNEQUIP_DRESS,NoticeConst.CS_EUIP_ITEM,NoticeConst.CS_UNEUIP_ITEM,NoticeConst.CS_EUIP_EXCHANGE,NoticeConst.CS_EUIP_SHIP_ITEM,NoticeConst.CS_UNEUIP_SHIP_ITEM,NoticeConst.CS_ADDPARTNERDRESSITEM,NoticeConst.CS_REMOVEPARTNERDRESSITEM);
         this.registerMultiCommand(EquipItemCommand,NoticeConst.CS_TREASURE_EXCHANGE,NoticeConst.CS_REQUEST_EQUIP_TREASURE,NoticeConst.CS_REQUEST_UNEQUIP_TREASURE);
         this.registerMultiCommand(EquipItemCommand,NoticeConst.CS_TREASURE_AND_EQUIP_EXCHANGE_ALL,NoticeConst.CS_TREASURE_EXCHANGE_ALL,NoticeConst.CS_EUIP_EXCHANGE_ALL);
         this.registerMultiCommand(EquipItemCommand,NoticeConst.CS_REQUEST_EQUIP_ELEMENT,NoticeConst.CS_REQUEST_UNEQUIP_ELEMENT,NoticeConst.CS_ELEMENT_EXCHANGE);
         this.registerMultiCommand(DevilFruitCommand,NoticeConst.HERO_ADD_DEVILFRUIT,NoticeConst.HERO_REMOVE_DEVILFRUIT,NoticeConst.CS_OPENDAIMONAPPLEBYITEM);
         this.registerCommand(NoticeConst.CS_VASSAL_CONQUER,ConquerCommand);
         this.registerCommand(NoticeConst.CS_SELLITEM,SellItemCommand);
         this.registerCommand(NoticeConst.CS_GEM_COMPOSE,ItemComposeCommand);
         this.registerCommand(NoticeConst.CS_USER_GETUSERID,UseNameOrIDGetInfoCommand);
         this.registerCommand(NoticeConst.CS_USER_GETUSER_DETAILINFOBYYID,GetOtherUserInfoCommand);
         this.registerCommand(NoticeConst.CS_USER_SERVERUSER_DETAILINFOBYYID,GetOtherUserInfoCommand);
         this.registerCommand(NoticeConst.CS_GUILD_GETGUILDINFOBYID,GetOtherGuildInfoCommand);
         this.registerCommand(NoticeConst.ENTER_SAILBOAT,EnterBoatCommand);
         this.registerCommand(NoticeConst.CS_SAILBOST_ADDNEWBUILDLIST,OpenBuildingListCommand);
         this.registerCommand(NoticeConst.CS_CDTIME_KITCHEN,BoatKitchenCommand);
         this.registerCommand(NoticeConst.ADD_FRIEND_BYID,FriendCommand);
         registerCommand(NoticeConst.GET_UNION_MEMBERLIST,UnionCommand);
         this.registerCommand(NoticeConst.CS_STRENGTHEN_CD,StrengthCDCommand);
         this.registerCommand(NoticeConst.CS_CAPTAIN_CLEARSAILCD,SailingCDCommand);
         this.registerCommand(NoticeConst.CS_SAILBOST_CLEARCD,BuildingListCDCommand);
         this.registerCommand(NoticeConst.CS_HERO_CLEARCDBYGOLD,TrainHeroCDCommand);
         this.registerCommand(NoticeConst.CS_COPY_CLEARFIGHTCDBYGOLD,BattleCDCommand);
         this.registerCommand(NoticeConst.ENTER_GAME,CopyOnHookReCommand);
         this.registerCommand(NoticeConst.OPENREADY_MODULE,ModuleMutexCommand);
         this.registerCommand(NoticeConst.HERO_LEARN_TRANSER_ROLE_HERO,HeroTranferCommand);
         this.registerCommand(NoticeConst.HERO_LEARN_NEW_SKILL,LeanNewSkillCommand);
         this.registerCommand(NoticeConst.HERO_LEARN_EQUIP_SKILL,EquipNewSkillCommand);
         this.registerCommand(NoticeConst.ADD_FRIEND_BYID,FriendCommand);
         this.registerCommand(NoticeConst.ADD_BLACK,FriendCommand);
         this.registerCommand(NoticeConst.CS_HERO_REBIRTH,HeroRebirthCommand);
         this.registerCommand(NoticeConst.CS_USERLOGIN,UserLoginCommand);
         this.registerCommand(NoticeConst.CS_LOGIN,LoginCommand);
         this.registerCommand(NoticeConst.CS_ROLESINFO,SelectRoleCommand);
         this.registerProxy(new CreateRoleProxy());
         this.registerCommand(NoticeConst.SHOW_EFFECT_MC,ShowEffectCommand);
         this.registerCommand(NoticeConst.TOWN_IN,TownInCommand);
         this.registerCommand(NoticeConst.TOWN_CLICKPLAYER,OtherUserInfoCommand);
         this.registerProxy(new OtherUserInfoProxy());
         registerCommand(NoticeConst.CS_USEITEM,UseItemCommand);
         registerCommand(NoticeConst.CS_ITEM_COMPOUND,UseItemCommand);
         registerCommand(NoticeConst.CHECK_ACTIVITY_COPY_CHECK_TIMES_OVER,ActivityCopyCheckTimesOverCommand);
         this.registerCommand(NoticeConst.SHOW_EXTENDS_MAX_HEROES_NUM_WINDOW,showExtendsHeroesMaxNumWindow);
         this.registerCommand(NoticeConst.SHOW_SEND_GIFT_TO_HEROE_WINDOW,ShowSendGiftPopUpWindow);
         this.registerMediator(new HeroesPropertyMediator());
         this.registerCommand(NoticeConst.UI_SOUL_TRNASFER_MAIN_WINDOW,OpenHeroSoulTransferModuleCommand);
         this.registerCommand(NoticeConst.OPEN_MANLY_HERO_WINDOW,ManlyHeroModuleCommand);
         this.registerCommand(NoticeConst.OPEN_MANLY_TWO_HEROWINDOW,ManlyTwoHeroWindowCommand);
         this.registerCommand(NoticeConst.CS_REQUEST_CHANGE_DRESS_SHOW,SendShowDressCommand);
         this.registerCommand(NoticeConst.CS_REQUEST_FASHION_ROOM,SendShowDressCommand);
         this.registerMultiCommand(ShopBuyCommand,NoticeConst.CS_BUY_KONGDAOBEI);
         this.registerCommand(NoticeConst.CS_PLAY_CARD_BATTLE,PlayCardBattleRecordCommand);
         this.registerCommand(NoticeConst.CS_PILL_EXP,PillExpCommand);
         registerProxy(new UseItemProxy(UseItemProxy.NAME));
         this.registerMediator(new TipsMediator());
         this.registerMediator(new TextTipsMediator());
         this.registerMediator(new ImgAndTextTipsMediator());
         this.registerMediator(new ItemEffectMediator());
         this.registerMediator(new NPCTaskMediator());
         this.registerMediator(new ClubMediator());
         this.registerProxy(new TaskProxy());
         this.registerProxy(new NpcTreasureProxy());
         this.registerProxy(new HeroEquipItemProxy());
         this.registerProxy(new ConquerVassalProxy());
         this.registerProxy(new WorldProxy());
         this.registerProxy(new ResearchProxy());
         this.registerProxy(new FriendProxy());
         this.registerProxy(new ShipProxy());
         this.registerProxy(new MsgReceiveCollProxy());
         this.registerProxy(new CopyOnHookProxy());
         this.registerProxy(new HeroDataProxy());
         this.registerProxy(new HeroInfoProxy());
         this.registerProxy(new DealDataAvaliableProxy());
         this.registerProxy(new BagProxy(BagProxy.NAME));
         registerProxy(new StoreProxy());
         registerProxy(new CompensateProxy(CompensateProxy.NAME));
         this.registerMultiCommand(CompensateCommand,NoticeConst.NOTICE_GET_COMPENSATE,NoticeConst.NOTICE_GET_ALLGIFT,NoticeConst.NOTICE_GET_BESTALLGIFT,NoticeConst.NOTICE_GET_GUILD_ALLGIFT,NoticeConst.NOTICE_GET_CROSSSERVER_GIFT);
         this.sendNotification(NoticeConst.START_UP);
         this.registerMediator(new SendMailMediator());
         registerProxy(new MailProxy());
         this.registerCommand(NoticeConst.CS_PLAY_BATTLE_RECORD,PlayBattleRecordCommand);
         this.registerCommand(NoticeConst.CS_PLAY_TEAM_WAR_RECORD,PlayBattleRecordCommand);
         this.registerCommand(NoticeConst.CS_PLAY_CROSSTEAM_BATTLE_RECORD,PlayBattleRecordCommand);
         this.registerCommand(NoticeConst.RECEIVED_BATTLE_DATA,TeamWarSingleBattleDataCompleteCommand);
         this.registerCommand(NoticeConst.REQUEST_ADD_GOOD_WILL_BY_GOLD,SendGoldToHeroCommand);
         this.registerCommand(NoticeConst.REQUEST_ADD_GOOD_WILL_BY_ITEM,SendItemToHeroCommand);
         this.registerCommand(NoticeConst.REQUEST_SEND_ALL_GIFT_TO_HERO,SendAllGiftToHeroCommand);
         this.registerCommand(NoticeConst.SHOW_SEND_ALL_GIFT_WINDOW,ShowAllGiftWindowCommand);
         this.registerCommand(NoticeConst.PLAY_AUTO_LOAD_SWF_ANIMATION,PlayAutoLoadSwfAnimationCommand);
         this.registerCommand(NoticeConst.SHOW_PRECISOUE_INHERIT_WINDOW,OpenHeroPreciouseInheritModuleCommand);
         this.registerCommand(NoticeConst.CLOSE_PRECISOUE_INHERIT_WINDOW,CloseHeroPreciouseInheritModuleCommand);
         this.registerCommand(NoticeConst.CS_IS_SHOW_SECRECHARGE,CommonCommand);
         this.registerCommand(NoticeConst.HERO_SHOW_EQUIP_ITEM_PROPERTY_CHANGE_ANIMATION,ShowHeroEquipItemPropertyChangeCommand);
         this.registerProxy(new BattleRecordPlayProxy());
         this.registerProxy(new TeamWarPreloadProxy());
         this.registerProxy(new ArenaNoticeProxy());
         this.registerMediator(new ArenaNoticeMediator());
         this.registerMediator(new AllBlueNoticeMediator());
         this.registerProxy(new AllBlueNoticeProxy());
         this.registerMediator(new GuideMediator());
         this.registerMediator(new PreventWallowMediator());
         this.registerCommand(NoticeConst.CS_SET_COSTNOTICE,SetCostNoticeCommand);
         this.registerProxy(new SetCostNoticeProxy());
         this.registerMultiCommand(ServiceWarUpdateFightInfoCommand,NoticeConst.CS_SERVICECHALLENGE_UPDATEUSERFIGHTINFO,NoticeConst.CS_GUILDSERVICEWAR_UPDATEUSERFIGHTINFO,NoticeConst.CS_GUILDSERVICEWAR_BUYMAXWINTIMES);
         this.registerProxy(new ServiceWarUpdateFightInfoProxy());
         AppFacade.instance.registerMediator(new SoundPlayMediator());
         this.registerCommand(NoticeConst.CHARGEGOLD_QUEST,CommonCommand);
         this.registerCommand(NoticeConst.SC_SET_TITEL,CommonCommand);
         this.registerCommand(NoticeConst.SC_DELETE_TITLE,CommonCommand);
         this.registerCommand(NoticeConst.SAVE_USER_CONFIG,CommonCommand);
         this.registerCommand(NoticeConst.GET_EXIT_TIPS_DATA,CommonCommand);
         this.registerCommand(NoticeConst.CS_GETDRESS_VALUE_ENTERGAME,CommonCommand);
         this.registerCommand(NoticeConst.CS_GUILDSERVICEWAR_GETGUILDWARINFO,CommonCommand);
         this.registerCommand(NoticeConst.CS_UPDATA_PETROOM_INFO,CommonCommand);
         this.registerProxy(new CommonProxy());
         this.registerCommand(NoticeConst.CS_PLAY_CARD_BATTLE,PlayCardBattleRecordCommand);
      }
      
      public function registerMultiCommand(param1:Class, ... rest) : void
      {
         while(rest.length)
         {
            this.registerCommand(rest.shift(),param1);
         }
      }
      
      public function removeMultiCommand(... rest) : void
      {
         while(rest.length)
         {
            this.removeCommand(rest.shift());
         }
      }
   }
}

