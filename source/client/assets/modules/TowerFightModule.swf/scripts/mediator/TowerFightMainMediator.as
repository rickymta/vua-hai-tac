package mediator
{
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.data.battle.BattleModuleParams;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import gameData.BigLevelData;
   import gameData.IniDataOfTowerFightMediator;
   import gameData.SmallLevelData;
   import gameData.requestStruck.RequestAddTowerFightTime;
   import gameData.requestStruck.RequestGetGift;
   import gameData.requestStruck.RequestGetNPCList;
   import gameData.requestStruck.RequestWatchBattle;
   import mmo.Core;
   import mmo.ext.color.ColorLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import proxy.TowerFightProxy;
   import util.Globalization;
   
   public class TowerFightMainMediator extends Mediator
   {
      
      public static const NAME:String = "TowerFightMainMediator";
      
      private var leftBattleTime:Label;
      
      private var leftBattleTimeValue:Label;
      
      public var requestAddBattleTime:Button;
      
      private var towerFightProxy:TowerFightProxy;
      
      private var battleWatchData:RequestWatchBattle;
      
      private var buy_Bg:UISkin;
      
      public function TowerFightMainMediator(param1:Object)
      {
         super(NAME,param1);
      }
      
      override public function onRegister() : void
      {
         this.towerFightProxy = AppFacade.instance.retrieveProxy(TowerFightProxy.NAME) as TowerFightProxy;
      }
      
      override public function onRemove() : void
      {
         this.towerFightProxy = null;
         this.leftBattleTime = null;
         this.leftBattleTimeValue = null;
         this.requestAddBattleTime = null;
      }
      
      public function resize() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:Number = NaN;
         if(Core.stgW > Core.baseStgW)
         {
            _loc1_ = Number(Core.baseStgW);
         }
         else
         {
            _loc1_ = Number(Core.stgW);
         }
         if(Core.stgH > Core.baseStgH)
         {
            _loc2_ = Number(Core.baseStgH);
         }
         else
         {
            _loc2_ = Number(Core.stgH);
         }
         if(this.leftBattleTime)
         {
            this.leftBattleTime.x = _loc1_ * 0.166667;
            this.leftBattleTime.y = _loc2_ * 0.9242424;
         }
         if(this.leftBattleTimeValue)
         {
            this.leftBattleTimeValue.x = _loc1_ * 0.240476;
            this.leftBattleTimeValue.y = _loc2_ * 0.9242424;
         }
         if(this.requestAddBattleTime)
         {
            this.requestAddBattleTime.x = _loc1_ * 0.253968;
            this.requestAddBattleTime.y = _loc2_ * 0.91969697;
         }
         if(this.buy_Bg)
         {
            this.buy_Bg.x = _loc1_ * 0.079365;
            this.buy_Bg.y = _loc2_ * 0.909091;
         }
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var battleData:BattleModuleParams = null;
         var sp:UISprite = null;
         var list:Vector.<BigLevelData> = null;
         var i:int = 0;
         var numOfHide:uint = 0;
         var j:int = 0;
         var hadPassAnySmallLevel:Boolean = false;
         var req:RequestGetGift = null;
         var cost:uint = 0;
         var pop:ConfirmSwitchShowWindow = null;
         var targetData:SmallLevelData = null;
         var smallData:SmallLevelData = null;
         var canAttack:Boolean = false;
         var info:String = null;
         var bigLevelData:BigLevelData = null;
         var small:SmallLevelData = null;
         var infos:String = null;
         var value:String = null;
         var notification:INotification = param1;
         switch(notification.getName())
         {
            case NoticeConst.STAGE_RESIZE:
               this.resize();
               break;
            case NoticeConst.BATTLE_PLAY_END_INFO:
               battleData = notification.getBody() as BattleModuleParams;
               if(Boolean(this.battleWatchData) && battleData.battleString == this.battleWatchData.battleString)
               {
                  this.sendNotification(TowerFightNotifications.TOWER_FIGHT_PLAY_EFFECT,this.towerFightProxy.towerData.indexBigLevelData(this.battleWatchData.bigid));
                  this.battleWatchData = null;
               }
               break;
            case TowerFightNotifications.TOWER_FIGHT_WATCH_BATTLE:
               this.battleWatchData = notification.getBody() as RequestWatchBattle;
               break;
            case TowerFightNotifications.QUIT_TOWER:
               this.towerFightProxy = null;
               break;
            case TowerFightNotifications.ENTER_TOWER:
               sp = this.viewComponent as UISprite;
               this.buy_Bg = UIManager.getUISkin("text_bg_17");
               this.buy_Bg.setSize(234,40);
               this.buy_Bg.x = 100;
               this.buy_Bg.y = 600;
               sp.addChild(this.buy_Bg);
               this.leftBattleTime = new Label(Globalization.getString("towerfight.58"),TextFormatLib.format_0xfcff00_12px);
               sp.addChild(this.leftBattleTime);
               this.leftBattleTime.x = 210;
               this.leftBattleTime.y = 610;
               this.leftBattleTimeValue = new Label("",new TextFormat("Verdana",14,ColorLib.green));
               sp.addChild(this.leftBattleTimeValue);
               this.leftBattleTimeValue.x = 303;
               this.leftBattleTimeValue.y = 610;
               this.requestAddBattleTime = new Button(Globalization.getString("towerfight.59"),TextFormatLib.format_0xFFB932_12px_songti,80,UIManager.getMultiUISkin("button_big"));
               this.requestAddBattleTime.x = 320;
               this.requestAddBattleTime.y = 607;
               sp.addChild(this.requestAddBattleTime);
               this.requestAddBattleTime.setToolTip(Globalization.getString("towerfight.60") + this.towerFightProxy.towerData.buyNumCostInfo.getGoldCostWithNum(this.towerFightProxy.towerData.buy_challenge_times + 1) + Globalization.getString("horn.7"));
               this.requestAddBattleTime.addEventListener(MouseEvent.CLICK,this.onRequestAddTime);
               this.towerFightProxy = AppFacade.instance.retrieveProxy(TowerFightProxy.NAME) as TowerFightProxy;
               this.ini_top_list(this.towerFightProxy);
               this.ini_level_info_component(this.towerFightProxy);
               this.ini_tower_level_army_list_info_component(this.towerFightProxy);
               this.ini_tower_level_get_reward_component(this.towerFightProxy);
               this.ini_tower_level_reward_component(this.towerFightProxy);
               this.ini_tower_npc_component(this.towerFightProxy);
               list = this.towerFightProxy.towerData.bigLevelList;
               i = 0;
               while(i < list.length)
               {
                  if(list[i].isHideLevelType && list[i].hideLevelIsOpen)
                  {
                     this.sendNotification(TowerFightNotifications.TOWER_FIGHT_UNLOCK_HIDE_LEVEL,list[i]);
                  }
                  i++;
               }
               this.leftBattleTimeValue.text = String(this.towerFightProxy.towerData.challenge_left_num);
               if(!this.towerFightProxy.towerData.currentMaxDeepSmallLevelData.isPassed)
               {
                  this.sendNotification(TowerFightNotifications.TOWER_FIGHT_ADD_ARROW_TO,this.towerFightProxy.towerData.currentMaxDeepSmallLevelData);
               }
               numOfHide = this.towerFightProxy.towerData.bigLevelList.length;
               j = 0;
               while(j < numOfHide)
               {
                  if(this.towerFightProxy.towerData.bigLevelList[j].isHideLevelType && this.towerFightProxy.towerData.bigLevelList[j].hideLevelIsOpen)
                  {
                     this.sendNotification(TowerFightNotifications.TOWER_FIGHT_UNLOCK_HIDE_LEVEL,this.towerFightProxy.towerData.bigLevelList[j]);
                  }
                  j++;
               }
               this.sendNotification(TowerFightNotifications.TOWER_FIGHT_REWARD_TIME_CHANGE,this.towerFightProxy.towerData);
               this.sendNotification(TowerFightNotifications.REFRESH_TOWER_FIGHT_NUM);
               this.resize();
               break;
            case TowerFightNotifications.TOWER_FIGHT_GET_AWARD:
               hadPassAnySmallLevel = this.towerFightProxy.towerData.hadPassAnySmallLevel();
               if(hadPassAnySmallLevel)
               {
                  if(this.towerFightProxy.towerData.freeRewardNum > 0)
                  {
                     req = this.towerFightProxy.towerData.rewardGetInfo();
                     this.towerFightProxy.requestGetGift(req);
                  }
                  else
                  {
                     cost = this.towerFightProxy.towerData.getRewardCostGold();
                     if(MainData.getInstance().userData.gold_num < cost)
                     {
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":Globalization.getString("towerfight.10"),
                           "textFormat":TextFormatLib.format_0xff0000_12px
                        });
                     }
                     else if(this.towerFightProxy.towerData.goldPrizeTime > 0)
                     {
                        if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_TOWRE_FIGHT_AWARDE))
                        {
                           this.onChooseGold();
                           return;
                        }
                        pop = PopUpCenter.confirmSwitchShowWin(new UISprite(),null,StringUtil.substitute(Globalization.getString("towerfight.46"),cost),this.onChooseGold,null,0,true);
                        (pop.cbAlertAgain as UISprite).addEventListener(ButtonEvent.Button_Update,function():void
                        {
                           var _loc1_:Array = null;
                           _loc1_ = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(CloseNoticeFuncNode.NODE_TOWRE_FIGHT_AWARDE,(pop.cbAlertAgain as SwitchButton).isCheck);
                           sendNotification(NoticeConst.CS_SET_COSTNOTICE,_loc1_);
                        });
                     }
                     else
                     {
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":Globalization.getString("towerfight.47"),
                           "textFormat":TextFormatLib.format_0xff0000_12px
                        });
                     }
                  }
               }
               else
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("towerfight.70"),
                     "textFormat":TextFormatLib.format_0xff0000_12px
                  });
               }
               break;
            case TowerFightNotifications.SMALL_LEVEL_NPC_LIST_REFRESHED:
               targetData = notification.getBody() as SmallLevelData;
               this.switchToConfigBattleWindow(targetData);
               break;
            case TowerFightNotifications.CHACK_SMALL_TOWER_FIGHT_LEVEL:
               smallData = notification.getBody() as SmallLevelData;
               if(smallData)
               {
                  if(smallData.isPassed)
                  {
                     this.switchToConfigBattleWindow(smallData);
                  }
                  else
                  {
                     canAttack = this.towerFightProxy.canAttack(uint(smallData.bigLevelid),uint(smallData.id));
                     if(canAttack)
                     {
                        this.switchToConfigBattleWindow(smallData);
                     }
                     else
                     {
                        info = this.towerFightProxy.canNotAttackTip(uint(smallData.bigLevelid),uint(smallData.id));
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":info,
                           "textFormat":TextFormatLib.format_0xff0000_12px
                        });
                     }
                  }
                  break;
               }
               throw new Error("CHACK_SMALL_TOWER_FIGHT_LEVEL wrong small:" + smallData);
            case TowerFightNotifications.CHACK_HIDE_TOWER_FIGHT_LEVEL:
            case TowerFightNotifications.CHACK_BIG_TOWER_FIGHT_LEVEL:
               bigLevelData = this.towerFightProxy.towerData.indexBigLevelData(uint(notification.getBody()));
               if(bigLevelData.id == this.towerFightProxy.towerData.currentBigLevelData.id)
               {
                  return;
               }
               if(this.towerFightProxy.towerData.canEnterBigLevel(uint(bigLevelData.id)))
               {
                  this.towerFightProxy.towerData.currentBigLevelData = bigLevelData;
                  this.sendNotification(TowerFightNotifications.ENTER_TOWER_BIG_NORMAL_LEVEL,bigLevelData);
                  if(!bigLevelData.isPassed && Boolean(bigLevelData.progressOfSmall))
                  {
                     small = bigLevelData.indexSmallLevelData(bigLevelData.progressOfSmall);
                     if(small)
                     {
                        this.sendNotification(TowerFightNotifications.TOWER_FIGHT_ADD_ARROW_TO,small);
                     }
                  }
                  break;
               }
               return;
            case TowerFightNotifications.REFRESH_TOWER_FIGHT_NUM:
               this.leftBattleTimeValue.text = String(this.towerFightProxy.towerData.challenge_left_num);
               infos = Globalization.getString("towerfight.11");
               value = StringUtil.substitute(infos,this.towerFightProxy.towerData.buyNumCostInfo.getGoldCostWithNum(this.towerFightProxy.towerData.buy_challenge_times + 1),this.towerFightProxy.towerData.leftBuyBattleTimeNum);
               this.requestAddBattleTime.setToolTip(value);
         }
      }
      
      protected function onChooseGold() : void
      {
         var _loc1_:uint = this.towerFightProxy.towerData.getRewardCostGold();
         var _loc2_:RequestGetGift = this.towerFightProxy.towerData.rewardGetInfo();
         _loc2_.refreshGoldCost(_loc1_);
         this.towerFightProxy.requestGetGift(_loc2_);
      }
      
      protected function onRequestAddTime(param1:MouseEvent) : void
      {
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc2_:uint = this.towerFightProxy.towerData.buyNumCostInfo.getGoldCostWithNum(this.towerFightProxy.towerData.buy_challenge_times + 1);
         var _loc3_:uint = this.towerFightProxy.towerData.MaxValue;
         if(_loc2_ > _loc3_)
         {
            _loc2_ = _loc3_;
         }
         if(this.towerFightProxy.towerData.leftBuyBattleTimeNum <= 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("towerfight.57"),
               "textFormat":TextFormatLib.format_0xff0000_12px
            });
         }
         else if(this.towerFightProxy.towerData.challenge_left_num >= this.towerFightProxy.towerData.challengeNumEachData)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("towerfight.13"),
               "textFormat":TextFormatLib.format_0xff0000_12px
            });
         }
         else
         {
            _loc4_ = Globalization.getString("towerfight.12");
            _loc5_ = StringUtil.substitute(_loc4_,_loc2_);
            PopUpCenter.confirmWin(_loc5_,this.onBuyTime,null,0,true);
         }
      }
      
      private function onBuyTime() : void
      {
         var _loc1_:RequestAddTowerFightTime = new RequestAddTowerFightTime();
         _loc1_.bellyCost = this.towerFightProxy.towerData.buyNumCostInfo.getBellyCostWithNum(this.towerFightProxy.towerData.buy_challenge_times + 1);
         var _loc2_:int = int(this.towerFightProxy.towerData.buyNumCostInfo.getGoldCostWithNum(this.towerFightProxy.towerData.buy_challenge_times + 1));
         var _loc3_:uint = this.towerFightProxy.towerData.MaxValue;
         if(_loc2_ > _loc3_)
         {
            _loc2_ = int(_loc3_);
         }
         _loc1_.goldCost = _loc2_;
         if(this.towerFightProxy.towerData.leftBuyBattleTimeNum > 0)
         {
            if(MainData.getInstance().userData.gold_num >= _loc1_.goldCost)
            {
               this.towerFightProxy.requestAddTowerFightTime(_loc1_);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("towerfight.10"),
                  "textFormat":TextFormatLib.format_0xff0000_12px
               });
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":"购买次数不足",
               "textFormat":TextFormatLib.format_0xff0000_12px
            });
         }
      }
      
      private function switchToConfigBattleWindow(param1:SmallLevelData) : void
      {
         var _loc4_:RequestGetNPCList = null;
         var _loc5_:IniDataOfTowerFightMediator = null;
         if(!AppFacade.instance.hasMediator(TowerFightChoosePannelMediator.NAME))
         {
            AppFacade.instance.registerMediator(new TowerFightChoosePannelMediator());
         }
         if(!this.towerFightProxy.canAttack(uint(param1.bigLevelid),uint(param1.id)))
         {
            return;
         }
         var _loc2_:SmallLevelData = param1;
         this.towerFightProxy.towerData.currentSmallLevelData = _loc2_;
         var _loc3_:Boolean = this.needRefreshSmallLevelNPC(_loc2_);
         if(_loc2_.isNPCMode && _loc3_)
         {
            _loc4_ = new RequestGetNPCList();
            _loc4_.smallid = uint(_loc2_.id);
            _loc4_.bigid = uint(_loc2_.bigLevelid);
            this.sendNotification(TowerFightNotifications.REQUEST_REFRESH_SMALL_LEVEL_NPC_LIST,_loc4_);
         }
         else
         {
            _loc5_ = new IniDataOfTowerFightMediator();
            _loc5_.root = this.viewComponent as UISprite;
            _loc5_.data = _loc2_;
            this.sendNotification(TowerFightNotifications.SHOW_TOWER_FIGHT_CHOOSE_PANNEL,_loc5_);
         }
      }
      
      private function needRefreshSmallLevelNPC(param1:SmallLevelData) : Boolean
      {
         var _loc2_:Object = MainData.getInstance().towerFight.getSmallLevelNPCData(uint(param1.id));
         if(Boolean(_loc2_) && !MainData.getInstance().towerFight.isOutTime(_loc2_))
         {
            return false;
         }
         return true;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [TowerFightNotifications.ENTER_TOWER,TowerFightNotifications.SMALL_LEVEL_NPC_LIST_REFRESHED,TowerFightNotifications.CHACK_SMALL_TOWER_FIGHT_LEVEL,TowerFightNotifications.CHACK_BIG_TOWER_FIGHT_LEVEL,TowerFightNotifications.REFRESH_TOWER_FIGHT_NUM,TowerFightNotifications.TOWER_FIGHT_GET_AWARD,TowerFightNotifications.QUIT_TOWER,TowerFightNotifications.CHACK_HIDE_TOWER_FIGHT_LEVEL,TowerFightNotifications.TOWER_FIGHT_WATCH_BATTLE,NoticeConst.BATTLE_PLAY_END_INFO,NoticeConst.STAGE_RESIZE];
      }
      
      private function ini_top_list(param1:TowerFightProxy) : void
      {
         var _loc2_:IniDataOfTowerFightMediator = new IniDataOfTowerFightMediator();
         _loc2_.root = this.viewComponent as UISprite;
         _loc2_.data = param1.towerData.topData;
         this.sendNotification(TowerFightNotifications.INI_TOWER_TOP_LIST_COMPONENT,_loc2_);
      }
      
      private function ini_level_info_component(param1:TowerFightProxy) : void
      {
         var _loc2_:IniDataOfTowerFightMediator = new IniDataOfTowerFightMediator();
         _loc2_.root = this.viewComponent as UISprite;
         _loc2_.data = param1.towerData;
         this.sendNotification(TowerFightNotifications.INI_TOWER_LEVEL_INFO_COMPONENT,_loc2_);
      }
      
      private function ini_tower_level_army_list_info_component(param1:TowerFightProxy) : void
      {
         var _loc2_:IniDataOfTowerFightMediator = new IniDataOfTowerFightMediator();
         _loc2_.root = this.viewComponent as UISprite;
         _loc2_.data = param1.towerData.currentBigLevelData;
         this.sendNotification(TowerFightNotifications.INI_TOWER_LEVEL_ARMY_LIST_INFO_COMPONENT,_loc2_);
      }
      
      private function ini_tower_level_get_reward_component(param1:TowerFightProxy) : void
      {
         var _loc2_:IniDataOfTowerFightMediator = new IniDataOfTowerFightMediator();
         _loc2_.root = this.viewComponent as UISprite;
         _loc2_.data = param1.towerData.currentBigLevelData;
         this.sendNotification(TowerFightNotifications.INI_TOWER_LEVEL_GET_REWARD_COMPONENT,_loc2_);
      }
      
      private function ini_tower_level_reward_component(param1:TowerFightProxy) : void
      {
         var _loc2_:IniDataOfTowerFightMediator = new IniDataOfTowerFightMediator();
         _loc2_.root = this.viewComponent as UISprite;
         _loc2_.data = param1.towerData.currentBigLevelData;
         this.sendNotification(TowerFightNotifications.INI_TOWER_LEVEL_REWARD_COMPONENT,_loc2_);
      }
      
      private function ini_tower_npc_component(param1:TowerFightProxy) : void
      {
         var _loc2_:IniDataOfTowerFightMediator = new IniDataOfTowerFightMediator();
         _loc2_.root = this.viewComponent as UISprite;
         _loc2_.data = param1.towerData.currentSmallLevelData;
         this.sendNotification(TowerFightNotifications.INI_TOWER_NPC_COMPONENT,_loc2_);
      }
   }
}

