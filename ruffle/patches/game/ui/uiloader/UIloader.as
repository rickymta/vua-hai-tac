package game.ui.uiloader
{
   import flash.display.Loader;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.TextEvent;
   import flash.events.TimerEvent;
   import flash.net.URLRequest;
   import flash.net.navigateToURL;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   import game.Environment;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.manager.com.XmlReader;
   import game.modules.loading.view.ControlLoading;
   import game.modules.loading.view.LoadingWindow;
   import game.modules.statistics.Statistics;
   import game.mvc.AppFacade;
   import game.mvc.module.ModuleManager;
   import game.ui.loaderMediator.LoaderMediator;
   import mmo.Config;
   import mmo.Core;
   import mmo.ui.control.UISprite;
   import mmo.ui.enum.TextLib;
   import mx.resources.ResourceManager;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   /**
    * Ruffle compatibility patch of the original UIloader.
    *
    * Original: once all files are downloaded, one ENTER_FRAME runs XmlManager.initXML(),
    * which parses ~60 MB of config XML (289 files). Under Ruffle that single frame blocks
    * the browser for a minute or more and Chrome reports "Page unresponsive".
    *
    * Patched: the same files are parsed into XmlReader's cache a few at a time, at most
    * WARM_BUDGET_MS of work per frame, with progress on the loading screen. initXML()
    * then runs as before but only reads cached XML. Order and results are unchanged.
    */
   public class UIloader extends UISprite
   {

      // Files XmlManager.initXML() reads, in the order it reads them.
      private static const WARM_LIST:String = "goods,sellers,itemconfig,affix,chapter,role,action,npc,teleport,task,worldres,town,port,gemCompose,reinforce_fee,heroes,pet,roomconfig,pet_skill,monster_teml_copyNeedNot,monsters,copy,army,team,copy_chain,copy_choose,auto_atk,res,question,tiaojiao_shijian,dish,kitchen,cook_lv,explore,exploreAccum,camp,jiu_guan,cabinUpgradeCost,level_up_exp,copy_team,elitecopy,herocopy,emblem,talks_event,talksData,worldResBattleTimeConfig,donategold,npcheader,vip,exit,speedConfig,st_lv_cost,sci_tech,copyPrize,prize,temp_msg_content,smelting,artificer,treasureConfig,treasure_level,treasure,skill,buffer,giftlevel,openterm,tan_suo,worldboss,bossInspire,daytask,integraltask,zhuanzhibiao,achievementParentType,achievementSubType,achieve,zhuanshengbiao,activity,mail,title,worldResConfig,battleBackGround,roleModelConfig,online_gift,online_reward_lib,sign,guide,vipDesc,teamconfig,battleTalk,arena_reward,valuablebook,recharge,active_degree,active_prize,campAttackPos,open_prize,duihuan,good_will,haogan_exp,goodwilltypeitem,xiaofei_leiji,exploreIntro,smeltIntro,trayMain,trayDower,stars,starexp,stargift,starstone,starattri,yingxiong_zhuanzhi,juhun,jierihuodong_jiangli,taojin,jierihuodong,gemExchange,hefu_activity,vipchongzhi,all_blue,portresaddtime,jieri_shop,huodong_jifen,group_battle,top_limit,honor_shop,win_streak,group_battle_ranking,gemExp,worship,Speaker,group_exchange,elves_level,elves_function,avatar,dig_active,dig_drop,npc_pirate,npc_res,prison,prison_big,prison_small,abyss_user,abyss_army,abyss_copy,abyss_enemyanchor,abyss_room,abyss_teleport,abyss_trigger,abyss_card,abyss_question,abyss_enemyanchorPoint,ernie,ernie_reward,copyNeedMonsterConf,card_config,card_name,card_hero,dress_strength,crystal,crystal_reward,crystalContent,discount_activity,discount_goods,summer_online_prize,name_exchange,layIn,foundation,card_set,card_activity,blood,blood_exchange,blood_ponits,blood_properties,blood_role_img,fashionprize,formationCachet,pet_illustrations,pet_skill_up,pet_illustrations_Content,tuitu,tuitu_army,tuitu_big,tuitu_fightLevel,tuitu_hero,tuitu_reward,randomboss,randombossprize,randombossteam,pet_room,answer_activity,answer_prize,questions,npctreasure,blackpearl_activity,blackpearl_reward,boatBattle,boatBattle_army,boatBattle_customs,boatBattle_recruit,boatBattle_shop,boatBattle_hero,roulette,TownClickIconConfig,groupWorship,chrismasWelfare,teamConquest,teamConquestContent,prestige_roulette,mountsRiding,pet_reproduce,domineer_hero,domineer_property,domineer,domineer_scene,payAgainreward,mounts,tehuishop,tehuishop_item,tehuishop_reward,valuereturn,LuckyPointer,LuckyPointer_reward,worldBoat,worldBoat_reward,worldBoat_shop,worldBoat_win_streak,worldBoatWar,worldNeptune,petattached_illustrations,worldBoatWar_Content,bounty,bounty_operation,bounty_reward,arena,worldNeptuneValue,turntable,turntable_reward,Scratch,Scratch_reward,daimonapple_rebirth,guildboss_skill,domineer_leader,guild_shop,guild_level,point_back,guaguale,element_exchange,element_game,elementContent,collection_words,collection_rewards,task_activity_info,task_activity,strongWorld_shop,strongWorld,week_rewards,heros_talent,strongWorld_paihang,heros_talent_up,black_market,black_market_goods,daimonapple_fuse,zaohun,daimonapple_split,role_change,role_change_item,mounts_Reward,sale,sale_item,prestige_salary,mountain_challenge,mountain_shop,mountain_battle_condition,genius,genius_skill,genius_store,genius_extra_property,genius_searching_reward,conquest_challenge,peak_fight,peak_honor_shop,twentyone_lucky,twentyone_shop,train_room,redpaper,mountain_second_challenge,mountain_second_reward,mountain_second_shop,mountain_second_state,mountain_second_team";

      private static const WARM_BUDGET_MS:int = 60;

      private var warmList:Array;

      private var warmIndex:int = 0;
      
      private var completeFn:Function;
      
      private var load:Loader;
      
      private var loadScene:MovieClip;
      
      private var timer:Timer;
      
      private var sprit:Sprite;
      
      private var loadList:Array;
      
      private var tipsXml:XML;
      
      private var lastByte:int = 0;
      
      private var currentByte:int = 0;
      
      private var lbs:String = "";
      
      private var isEnd:Boolean = false;
      
      private var reLoadingComplete:Function;
      
      public function UIloader(param1:Function)
      {
         super();
         this.completeFn = param1;
         this.load = new Loader();
         this.load.contentLoaderInfo.addEventListener(Event.COMPLETE,this.onLoadComplete);
         this.initUITextLib();
      }
      
      public function start(param1:XML = null) : void
      {
         Core.tipsXml = param1;
         this.tipsXml = param1;
         new LoadingWindow();
         new ControlLoading();
         this.loadList = XmlManager.getList().concat(UIManager.getFileList());
         this.load.load(new URLRequest(Config.mainAssetsPath + "swfs/init_loading.swf"));
      }
      
      private function onLoadComplete(param1:Event) : void
      {
         this.sprit = new Sprite();
         stage.addEventListener(Event.RESIZE,this.onResizeHandler);
         var _loc2_:Class = this.load.contentLoaderInfo.applicationDomain.getDefinition("InitLoading") as Class;
         this.loadScene = new _loc2_();
         this.loadScene.addEventListener(TextEvent.LINK,this.onLinkHandler);
         this.sprit.graphics.beginFill(0);
         this.sprit.graphics.drawRect(0,0,stage.stageWidth,stage.stageHeight);
         this.sprit.graphics.endFill();
         this.addChild(this.sprit);
         this.loadScene.x = (this.stage.stageWidth - this.loadScene.width) / 2;
         this.loadScene.y = (this.stage.stageHeight - this.loadScene.height) / 2;
         this.addChild(this.loadScene);
         if(this.tipsXml != null)
         {
            this.loadScene.tip = this.tipsXml.tips[Math.random() * this.tipsXml.children().length() >> 0].@text;
         }
         Core.loadingScene = new _loc2_();
         var _loc3_:Class = this.load.contentLoaderInfo.applicationDomain.getDefinition("PanelLoading") as Class;
         Core.loadingPanel = new _loc3_();
         Core.controlLoading = new _loc3_();
         AppFacade.instance.registerMediator(new LoaderMediator(this));
         this.timer = new Timer(40,0);
         this.timer.addEventListener(TimerEvent.TIMER,this.onTimerHandler);
         Core.dataLib.load(this.loadList,this.complete,this.progress,this.startLoad,0,this.onLoadError);
      }
      
      private function onResizeHandler(param1:Event) : void
      {
         this.sprit.graphics.clear();
         this.sprit.graphics.beginFill(0);
         this.sprit.graphics.drawRect(0,0,stage.stageWidth,stage.stageHeight);
         this.sprit.graphics.endFill();
         this.loadScene.x = (Core.stgW - this.loadScene.width) / 2;
         this.loadScene.y = (Core.stgH - this.loadScene.height) / 2;
      }
      
      private function removeTimer() : void
      {
         this.timer.stop();
         this.timer.removeEventListener(TimerEvent.TIMER,this.onTimerHandler);
      }
      
      private function onEnterFrameHandler(param1:Event) : void
      {
         var _loc2_:XmlReader = XmlReader.instance;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         if(_loc2_ != null && _loc2_.isPackage)
         {
            if(this.warmList == null)
            {
               _loc3_ = getTimer();
               _loc2_.initData();
               trace("[vht] xml index " + (getTimer() - _loc3_) + " ms");
               this.warmList = WARM_LIST.split(",");
               this.warmIndex = 0;
               return;
            }
            if(this.warmIndex < this.warmList.length)
            {
               _loc3_ = getTimer();
               while(this.warmIndex < this.warmList.length && getTimer() - _loc3_ < WARM_BUDGET_MS)
               {
                  _loc5_ = getTimer();
                  _loc2_.getXml(this.warmList[this.warmIndex]);
                  if(getTimer() - _loc5_ > 300)
                  {
                     trace("[vht] xml " + this.warmList[this.warmIndex] + " " + (getTimer() - _loc5_) + " ms");
                  }
                  this.warmIndex++;
               }
               _loc4_ = this.warmIndex * 100 / this.warmList.length;
               this.setLoadingContext(ResourceManager.getInstance().getString("Globalization","loadingTips.10") + " " + _loc4_ + "%",_loc4_);
               return;
            }
         }
         this.removeEventListener(Event.ENTER_FRAME,this.onEnterFrameHandler);
         _loc5_ = getTimer();
         XmlManager.initXML();
         trace("[vht] initXML " + (getTimer() - _loc5_) + " ms");
         _loc5_ = getTimer();
         UIManager.initUIData();
         trace("[vht] initUIData " + (getTimer() - _loc5_) + " ms");
         _loc5_ = getTimer();
         ModuleManager.instance.initModules(XmlManager.getXml("module"),this.completeFn);
         trace("[vht] initModules " + (getTimer() - _loc5_) + " ms");
         XmlManager.clearXml("module");
         Statistics.GameEvent(Statistics.FLASHLOADED);
      }
      
      private function complete() : void
      {
         this.lastByte = 0;
         this.timer.stop();
         this.setLoadingContext(ResourceManager.getInstance().getString("Globalization","loadingTips.10"),100);
         this.addEventListener(Event.ENTER_FRAME,this.onEnterFrameHandler);
      }
      
      private function initUITextLib() : void
      {
         TextLib.text1 = Globalization.queding;
         TextLib.text2 = Globalization.quxiao;
         TextLib.text3 = Globalization.getString("Gl.180");
         TextLib.text4 = Globalization.getString("Gl.181");
         TextLib.text5 = Globalization.getString("Gl.182");
      }
      
      private function progress() : void
      {
         this.loadScene.render(Globalization.getString("loading.2") + this.lbs,Core.dataLib.proPercent);
      }
      
      private function startLoad() : void
      {
         this.timer.start();
      }
      
      private function onLoadError() : void
      {
         if(Environment.loadingParams.forumURL != null && Environment.loadingParams.forumURL != "" && Environment.loadingParams.forumURL != undefined)
         {
            this.loadScene.render(StringUtil.substitute(Globalization.getString("loading.4"),Environment.loadingParams.forumURL),Core.dataLib.proPercent);
         }
         else
         {
            this.loadScene.render(Globalization.getString("loading.3"),Core.dataLib.proPercent);
         }
         this.removeTimer();
      }
      
      private function onLinkHandler(param1:TextEvent) : void
      {
         navigateToURL(new URLRequest(param1.text),"_blank");
      }
      
      private function onTimerHandler(param1:TimerEvent) : void
      {
         this.currentByte = Core.dataLib.nowBytes;
         this.lbs = Core.dataLib.proPercent + "% " + (this.currentByte - this.lastByte >> 0) / 40 + "kb/s";
         this.lastByte = this.currentByte;
         this.loadScene.render(Globalization.getString("loading.2") + this.lbs,Core.dataLib.proPercent);
      }
      
      public function removeLoading() : void
      {
         stage.removeEventListener(Event.RESIZE,this.onResizeHandler);
         this.removeChild(this.sprit);
         if(Boolean(this.loadScene) && this.loadScene.parent != null)
         {
            this.removeChild(this.loadScene);
         }
      }
      
      public function reLoading(param1:Array, param2:Function) : void
      {
         this.timer.start();
         this.isEnd = true;
         this.reLoadingComplete = param2;
         Core.dataLib.load(param1,this.endLoading,this.progress,this.startLoad,0,this.onLoadError);
      }
      
      private function endLoading() : void
      {
         this.removeTimer();
         this.reLoadingComplete();
      }
      
      public function setLoadingContext(param1:String, param2:int = 100) : void
      {
         this.loadScene.render(param1,param2);
      }
      
      public function setVisible(param1:Boolean) : void
      {
         this.visible = param1;
      }
   }
}

