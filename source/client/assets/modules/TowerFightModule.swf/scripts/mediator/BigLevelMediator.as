package mediator
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import gameData.BigLevelData;
   import gameData.RewardGetThingsInfo;
   import gameData.TowerData;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.slot.Slot;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import proxy.TowerFightProxy;
   import util.Globalization;
   import view.BigLevelUIOfTowerFight;
   import view.BigTowerTipOfTowerFight;
   import view.TowerFightStageUI;
   
   public class BigLevelMediator extends PirateMediator
   {
      
      public static const NAME:String = "TowerFightMediator";
      
      public var bigTowerTip:BigTowerTipOfTowerFight;
      
      private var flag:Boolean;
      
      private var hide1ID:String;
      
      private var hide2ID:String;
      
      private var hide3ID:String;
      
      private var hide4ID:String;
      
      private var hide5ID:String;
      
      public function BigLevelMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.getView().getAward.addEventListener(MouseEvent.CLICK,this.onClickHande);
         this.getView().getAward.addEventListener(MouseEvent.ROLL_OVER,this.onAwardOver);
         this.getView().getAward.addEventListener(MouseEvent.ROLL_OUT,this.onAwardOut);
      }
      
      private function onAwardOut(param1:MouseEvent) : void
      {
         this.getView().getAwardTip.visible = false;
      }
      
      private function onAwardOver(param1:MouseEvent) : void
      {
         var _loc2_:Point = null;
         if(this.flag)
         {
            _loc2_ = this.getCtrlRobTipPosition(param1.currentTarget as Button);
            this.getView().getAwardTip.x = _loc2_.x;
            this.getView().getAwardTip.y = _loc2_.y - 5;
            this.getView().getAwardTip.visible = true;
            this.getView().getAward.unSetToolTip();
            this.getView().getAwardTip.goodsBg.height = 180 + this.getView().getAwardTip.goodList.height;
         }
      }
      
      private function getCtrlRobTipPosition(param1:Button) : Point
      {
         var _loc2_:Rectangle = param1.getBounds(param1.parent);
         var _loc3_:Point = param1.parent.localToGlobal(new Point(_loc2_.x + _loc2_.width + 2,_loc2_.y + _loc2_.height + 2));
         _loc3_.x > Core.stgW - this.getView().getAwardTip.width - 3 && (_loc3_.x = Core.stgW - this.getView().getAwardTip.width - 3);
         _loc3_.x < 0 && (_loc3_.x = 0);
         _loc3_.y > Core.stgH - this.getView().getAwardTip.height && (_loc3_.y = _loc3_.y - (param1.height + this.getView().getAwardTip.height));
         return _loc3_;
      }
      
      private function onClickHande(param1:MouseEvent) : void
      {
         sendNotification(TowerFightNotifications.TOWER_FIGHT_GET_AWARD);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [TowerFightNotifications.INI_TOWER_LEVEL_REWARD_COMPONENT,TowerFightNotifications.INI_TOWER_LEVEL_INFO_COMPONENT,TowerFightNotifications.TOWER_FIGHT_UNLOCK_BIG_LEVEL,TowerFightNotifications.TOWER_FIGHT_DELETE_HIDE_LEVEL,TowerFightNotifications.ENTER_TOWER_BIG_NORMAL_LEVEL,TowerFightNotifications.TOWER_FIGHT_REWARD_TIME_CHANGE,TowerFightNotifications.TOWER_FIGHT_REWARD_THINGS_CHANGE,TowerFightNotifications.TOWER_FIGHT_UNLOCK_HIDE_LEVEL,TowerFightNotifications.TOWER_FIGHT_PLAY_EFFECT,NoticeConst.STAGE_RESIZE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc3_:UISprite = null;
         var _loc4_:TowerData = null;
         var _loc5_:TowerFightProxy = null;
         var _loc6_:TowerData = null;
         var _loc7_:RewardGetThingsInfo = null;
         var _loc8_:BigLevelData = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:Slot = null;
         switch(param1.getName())
         {
            case TowerFightNotifications.INI_TOWER_LEVEL_REWARD_COMPONENT:
               _loc3_ = param1.getBody().root;
               _loc2_ = param1.getBody().data;
               break;
            case TowerFightNotifications.TOWER_FIGHT_UNLOCK_BIG_LEVEL:
               _loc2_ = param1.getBody();
               this.unlockBigLevel(_loc2_);
               break;
            case TowerFightNotifications.INI_TOWER_LEVEL_INFO_COMPONENT:
               _loc3_ = param1.getBody().root;
               _loc2_ = param1.getBody();
               _loc4_ = _loc2_.data as TowerData;
               this.getView().yuansu.text = String(_loc4_.elementStone);
               this.getView().nengliang.text = String(_loc4_.energyStone);
               this.getView().emoyinzi.text = String(_loc4_.emoyinziStone);
               _loc4_.addEventListener(TowerData.EVT_STONE_INFO_CHANGE,this.onChangeValue);
               this.intBigLevel(_loc2_.data,_loc3_);
               break;
            case TowerFightNotifications.TOWER_FIGHT_UNLOCK_HIDE_LEVEL:
               _loc2_ = param1.getBody();
               this.unlockHide(_loc2_);
               break;
            case TowerFightNotifications.TOWER_FIGHT_DELETE_HIDE_LEVEL:
               _loc2_ = param1.getBody();
               this.delHide(_loc2_);
               break;
            case TowerFightNotifications.ENTER_TOWER_BIG_NORMAL_LEVEL:
               _loc2_ = param1.getBody();
               _loc5_ = AppFacade.instance.retrieveProxy(TowerFightProxy.NAME) as TowerFightProxy;
               this.enterBigLevel(_loc5_.towerData);
               sendNotification(TowerFightNotifications.REFRESH_TOWER_LEVEL_ARMY_LIST_INFO_COMPONENT,_loc5_.towerData);
               sendNotification(TowerFightNotifications.INI_TOWER_LEVEL_GET_REWARD_COMPONENT,(_loc2_ as BigLevelData).getThings);
               break;
            case TowerFightNotifications.TOWER_FIGHT_REWARD_TIME_CHANGE:
               _loc2_ = param1.getBody();
               _loc6_ = _loc2_ as TowerData;
               this.getView().shengyucishu.htmlText = StringUtil.substitute(Globalization.getString("towerfight.67"),_loc6_.freeRewardNum);
               this.getView().shengyucishuGold.htmlText = StringUtil.substitute(Globalization.getString("towerfight.68"),_loc6_.goldPrizeTime);
               MainData.getInstance().exitTipsData.impelCount = _loc6_.freeRewardNum;
               if(_loc6_.freeRewardNum + _loc6_.goldPrizeTime == 0)
               {
                  this.getView().costGlod.visible = false;
               }
               else
               {
                  this.getView().costGlod.htmlText = StringUtil.substitute(Globalization.getString("towerfight.2"),_loc6_.getRewardCostGold());
               }
               break;
            case TowerFightNotifications.TOWER_FIGHT_REWARD_THINGS_CHANGE:
               _loc2_ = param1.getBody();
               _loc6_ = _loc2_ as TowerData;
               _loc7_ = _loc6_.rewardInfo();
               if(_loc7_.belly == 0 && _loc7_.exp == 0 && _loc7_.elementStone == 0 && _loc7_.energyStone == 0)
               {
                  this.getView().getAward.setToolTip(Globalization.getString("towerfight.50"));
                  this.flag = false;
               }
               else
               {
                  this.flag = true;
                  this.getView().getAwardTip.belly.text = String(_loc7_.belly);
                  this.getView().getAwardTip.exp.text = String(_loc7_.exp);
                  this.getView().getAwardTip.element.text = String(_loc7_.elementStone);
                  this.getView().getAwardTip.energy.text = String(_loc7_.energyStone);
                  this.getView().getAwardTip.demonKernel.text = String(_loc7_.demonKernel);
                  if(_loc7_.items.length != 0)
                  {
                     _loc9_ = int(_loc7_.items.length);
                     _loc10_ = 0;
                     while(_loc10_ < _loc9_)
                     {
                        _loc11_ = new Slot();
                        _loc11_.setItem(_loc7_.items[_loc10_],false,false,false,false);
                        this.getView().getAwardTip.goodList.addChild(_loc11_);
                        _loc10_++;
                     }
                  }
               }
               break;
            case TowerFightNotifications.TOWER_FIGHT_PLAY_EFFECT:
               _loc2_ = param1.getBody();
               _loc8_ = _loc2_ as BigLevelData;
               switch(_loc8_.levelIndex)
               {
                  case 1:
                     if(this.getView().passLevel1Effect)
                     {
                        this.getView().passLevel1Effect.x = 700;
                        this.getView().passLevel1Effect.y = 200;
                        this.getView().passLevel1Effect.addFrameScript(this.getView().passLevel1Effect.totalFrames - 1,this.onFrame);
                        this.getView().passLevel1Effect.visible = true;
                        this.getView().passLevel1Effect.play();
                     }
                     break;
                  case 2:
                     if(this.getView().passLevel2Effect)
                     {
                        this.getView().passLevel2Effect.x = 700;
                        this.getView().passLevel2Effect.y = 200;
                        this.getView().passLevel2Effect.addFrameScript(this.getView().passLevel2Effect.totalFrames - 1,this.onFrame);
                        this.getView().passLevel2Effect.visible = true;
                        this.getView().passLevel2Effect.play();
                     }
                     break;
                  case 3:
                     if(this.getView().passLevel3Effect)
                     {
                        this.getView().passLevel3Effect.x = 700;
                        this.getView().passLevel3Effect.y = 200;
                        this.getView().passLevel3Effect.addFrameScript(this.getView().passLevel3Effect.totalFrames - 1,this.onFrame);
                        this.getView().passLevel3Effect.visible = true;
                        this.getView().passLevel3Effect.play();
                     }
                     break;
                  case 7:
                     if(this.getView().passLevel4Effect)
                     {
                        this.getView().passLevel4Effect.x = 700;
                        this.getView().passLevel4Effect.y = 200;
                        this.getView().passLevel4Effect.addFrameScript(this.getView().passLevel4Effect.totalFrames - 1,this.onFrame);
                        this.getView().passLevel4Effect.visible = true;
                        this.getView().passLevel4Effect.play();
                     }
                     break;
                  case 4:
                     if(this.getView().passLevel5Effect)
                     {
                        this.getView().passLevel5Effect.x = 700;
                        this.getView().passLevel5Effect.y = 200;
                        this.getView().passLevel5Effect.addFrameScript(this.getView().passLevel4Effect.totalFrames - 1,this.onFrame);
                        this.getView().passLevel5Effect.visible = true;
                        this.getView().passLevel5Effect.play();
                     }
               }
               break;
            case NoticeConst.STAGE_RESIZE:
               this.getView().setAlignRightUIPos();
         }
      }
      
      private function onChangeValue(param1:Event) : void
      {
         var _loc2_:TowerData = param1.currentTarget as TowerData;
         this.getView().yuansu.text = String(_loc2_.elementStone);
         this.getView().nengliang.text = String(_loc2_.energyStone);
         this.getView().emoyinzi.text = String(_loc2_.emoyinziStone);
      }
      
      public function unlockBigLevel(param1:Object) : void
      {
         switch(param1.currentMaxDeepBigLevelData.levelIndex)
         {
            case 1:
               this.getView().bigLevel.redTower.red2.mouseEnabled = false;
               this.getView().bigLevel.redTower.red3.mouseEnabled = false;
               this.getView().bigLevel.redTower.red4.mouseEnabled = false;
               this.getView().bigLevel.redTower.red5.mouseEnabled = false;
               this.getView().bigLevel.redTower.red6.mouseEnabled = false;
               this.getView().bigLevel.redTower.red2.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red3.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red4.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.towerLevel2.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.towerLevel3.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.towerLevel4.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.towerLevel5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.towerLevel6.filters = [FilterLib.enbaleFilter];
               this.getView().oneTower.addFrameScript(this.getView().oneTower.totalFrames - 1,this.onFrame1);
               this.getView().oneTower.visible = true;
               this.getView().oneTower.play();
               break;
            case 2:
               this.getView().bigLevel.redTower.red2.filters = [];
               this.getView().bigLevel.redTower.red2.mouseEnabled = true;
               this.getView().bigLevel.redTower.red3.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red3.mouseEnabled = false;
               this.getView().bigLevel.redTower.red4.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red4.mouseEnabled = false;
               this.getView().bigLevel.redTower.red5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red5.mouseEnabled = false;
               this.getView().bigLevel.redTower.red6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red6.mouseEnabled = false;
               this.getView().bigLevel.monsterTower.monster2.filters = [];
               this.getView().bigLevel.monsterTower.monster2.mouseEnabled = true;
               this.getView().bigLevel.monsterTower.monster3.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.monsterTower.monster3.mouseEnabled = false;
               this.getView().bigLevel.monsterTower.monster4.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.monsterTower.monster4.mouseEnabled = false;
               this.getView().bigLevel.monsterTower.monster5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.monsterTower.monster5.mouseEnabled = false;
               this.getView().bigLevel.monsterTower.monster6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.monsterTower.monster6.mouseEnabled = false;
               this.getView().bigLevel.hunderTower.hunger3.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.hunderTower.hunger3.mouseEnabled = false;
               this.getView().bigLevel.hunderTower.hunger4.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.hunderTower.hunger4.mouseEnabled = false;
               this.getView().bigLevel.hunderTower.hunger5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.hunderTower.hunger6.mouseEnabled = false;
               this.getView().bigLevel.hunderTower.hunger6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.hunderTower.hunger5.mouseEnabled = false;
               this.getView().bigLevel.towerLevel2.filters = [];
               this.getView().bigLevel.towerLevel3.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.towerLevel4.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.towerLevel5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.towerLevel6.filters = [FilterLib.enbaleFilter];
               this.getView().twoTower.addFrameScript(this.getView().twoTower.totalFrames - 1,this.onFrame2);
               this.getView().twoTower.visible = true;
               this.getView().twoTower.play();
               break;
            case 3:
               this.getView().bigLevel.redTower.red1.filters = [];
               this.getView().bigLevel.redTower.red2.filters = [];
               this.getView().bigLevel.redTower.red3.filters = [];
               this.getView().bigLevel.monsterTower.monster1.filters = [];
               this.getView().bigLevel.monsterTower.monster2.filters = [];
               this.getView().bigLevel.monsterTower.monster3.filters = [];
               this.getView().bigLevel.hunderTower.hunger1.filters = [];
               this.getView().bigLevel.hunderTower.hunger1.filters = [];
               this.getView().bigLevel.hunderTower.hunger1.filters = [];
               this.getView().bigLevel.redTower.red3.mouseEnabled = true;
               this.getView().bigLevel.monsterTower.monster3.mouseEnabled = true;
               this.getView().bigLevel.hunderTower.hunger3.mouseEnabled = true;
               this.getView().bigLevel.towerLevel1.filters = [];
               this.getView().bigLevel.towerLevel2.filters = [];
               this.getView().bigLevel.towerLevel3.filters = [];
               this.getView().bigLevel.towerLevel4.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red4.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red4.mouseEnabled = false;
               this.getView().bigLevel.redTower.red5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red5.mouseEnabled = false;
               this.getView().bigLevel.redTower.red6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red6.mouseEnabled = false;
               this.getView().bigLevel.hunderTower.hunger4.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.hunderTower.hunger4.mouseEnabled = false;
               this.getView().bigLevel.hunderTower.hunger5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.hunderTower.hunger5.mouseEnabled = false;
               this.getView().bigLevel.hunderTower.hunger6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.hunderTower.hunger6.mouseEnabled = false;
               this.getView().bigLevel.monsterTower.monster4.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.monsterTower.monster4.mouseEnabled = false;
               this.getView().bigLevel.monsterTower.monster5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.monsterTower.monster5.mouseEnabled = false;
               this.getView().bigLevel.monsterTower.monster6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.monsterTower.monster6.mouseEnabled = false;
               this.getView().threeTower.addFrameScript(this.getView().threeTower.totalFrames - 1,this.onFrame3);
               this.getView().threeTower.visible = true;
               this.getView().threeTower.play();
               break;
            case 4:
               this.getView().bigLevel.redTower.red1.filters = [];
               this.getView().bigLevel.redTower.red2.filters = [];
               this.getView().bigLevel.redTower.red3.filters = [];
               this.getView().bigLevel.monsterTower.monster1.filters = [];
               this.getView().bigLevel.monsterTower.monster2.filters = [];
               this.getView().bigLevel.monsterTower.monster3.filters = [];
               this.getView().bigLevel.hunderTower.hunger1.filters = [];
               this.getView().bigLevel.hunderTower.hunger1.filters = [];
               this.getView().bigLevel.hunderTower.hunger1.filters = [];
               this.getView().bigLevel.redTower.red3.mouseEnabled = true;
               this.getView().bigLevel.monsterTower.monster3.mouseEnabled = true;
               this.getView().bigLevel.hunderTower.hunger3.mouseEnabled = true;
               this.getView().bigLevel.towerLevel1.filters = [];
               this.getView().bigLevel.towerLevel2.filters = [];
               this.getView().bigLevel.towerLevel3.filters = [];
               this.getView().bigLevel.redTower.red4.filters = [];
               this.getView().bigLevel.redTower.red4.mouseEnabled = true;
               this.getView().bigLevel.monsterTower.monster4.filters = [];
               this.getView().bigLevel.monsterTower.monster4.mouseEnabled = true;
               this.getView().bigLevel.hunderTower.hunger4.filters = [];
               this.getView().bigLevel.hunderTower.hunger4.mouseEnabled = true;
               this.getView().bigLevel.towerLevel4.filters = [];
               this.getView().bigLevel.redTower.red5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red5.mouseEnabled = false;
               this.getView().bigLevel.redTower.red6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red6.mouseEnabled = false;
               this.getView().bigLevel.hunderTower.hunger5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.hunderTower.hunger5.mouseEnabled = false;
               this.getView().bigLevel.hunderTower.hunger6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.hunderTower.hunger6.mouseEnabled = false;
               this.getView().bigLevel.monsterTower.monster5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.monsterTower.monster5.mouseEnabled = false;
               this.getView().bigLevel.monsterTower.monster6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.monsterTower.monster6.mouseEnabled = false;
               this.getView().bigLevel.fourTower.hot5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.fourTower.hot5.mouseEnabled = false;
               this.getView().bigLevel.fourTower.hot6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.fourTower.hot6.mouseEnabled = false;
               this.getView().fourTower.addFrameScript(this.getView().fourTower.totalFrames - 1,this.onFrame4);
               this.getView().fourTower.visible = true;
               this.getView().fourTower.play();
               break;
            case 5:
               this.getView().bigLevel.redTower.red1.filters = [];
               this.getView().bigLevel.redTower.red2.filters = [];
               this.getView().bigLevel.redTower.red3.filters = [];
               this.getView().bigLevel.redTower.red4.filters = [];
               this.getView().bigLevel.monsterTower.monster1.filters = [];
               this.getView().bigLevel.monsterTower.monster2.filters = [];
               this.getView().bigLevel.monsterTower.monster3.filters = [];
               this.getView().bigLevel.monsterTower.monster4.filters = [];
               this.getView().bigLevel.hunderTower.hunger1.filters = [];
               this.getView().bigLevel.hunderTower.hunger2.filters = [];
               this.getView().bigLevel.hunderTower.hunger3.filters = [];
               this.getView().bigLevel.hunderTower.hunger4.filters = [];
               this.getView().bigLevel.fourTower.hot5.filters = [];
               this.getView().bigLevel.fourTower.hot5.mouseEnabled = true;
               this.getView().bigLevel.fourTower.hot6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.fourTower.hot6.mouseEnabled = false;
               this.getView().bigLevel.redTower.red5.filters = [];
               this.getView().bigLevel.redTower.red5.mouseEnabled = true;
               this.getView().bigLevel.redTower.red6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red6.mouseEnabled = false;
               this.getView().bigLevel.monsterTower.monster5.filters = [];
               this.getView().bigLevel.monsterTower.monster5.mouseEnabled = true;
               this.getView().bigLevel.monsterTower.monster6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.monsterTower.monster6.mouseEnabled = false;
               this.getView().bigLevel.hunderTower.hunger5.filters = [];
               this.getView().bigLevel.hunderTower.hunger5.mouseEnabled = true;
               this.getView().bigLevel.hunderTower.hunger6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.hunderTower.hunger6.mouseEnabled = false;
               this.getView().bigLevel.fiveTower.fiveTower5.filters = [];
               this.getView().bigLevel.fiveTower.fiveTower5.mouseEnabled = true;
               this.getView().bigLevel.fiveTower.fiveTower6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.fiveTower.fiveTower6.mouseEnabled = false;
               this.getView().bigLevel.towerLevel1.filters = [];
               this.getView().bigLevel.towerLevel2.filters = [];
               this.getView().bigLevel.towerLevel3.filters = [];
               this.getView().bigLevel.towerLevel4.filters = [];
               this.getView().bigLevel.towerLevel5.filters = [];
               this.getView().bigLevel.towerLevel6.filters = [FilterLib.enbaleFilter];
               break;
            case 6:
               this.getView().bigLevel.redTower.red1.filters = [];
               this.getView().bigLevel.redTower.red2.filters = [];
               this.getView().bigLevel.redTower.red3.filters = [];
               this.getView().bigLevel.redTower.red4.filters = [];
               this.getView().bigLevel.monsterTower.monster1.filters = [];
               this.getView().bigLevel.monsterTower.monster2.filters = [];
               this.getView().bigLevel.monsterTower.monster3.filters = [];
               this.getView().bigLevel.monsterTower.monster4.filters = [];
               this.getView().bigLevel.hunderTower.hunger1.filters = [];
               this.getView().bigLevel.hunderTower.hunger2.filters = [];
               this.getView().bigLevel.hunderTower.hunger3.filters = [];
               this.getView().bigLevel.hunderTower.hunger4.filters = [];
               this.getView().bigLevel.fourTower.hot5.filters = [];
               this.getView().bigLevel.fourTower.hot5.mouseEnabled = true;
               this.getView().bigLevel.fourTower.hot6.filters = [];
               this.getView().bigLevel.fourTower.hot6.mouseEnabled = true;
               this.getView().bigLevel.redTower.red5.filters = [];
               this.getView().bigLevel.redTower.red5.mouseEnabled = true;
               this.getView().bigLevel.redTower.red6.filters = [];
               this.getView().bigLevel.redTower.red6.mouseEnabled = true;
               this.getView().bigLevel.monsterTower.monster5.filters = [];
               this.getView().bigLevel.monsterTower.monster5.mouseEnabled = true;
               this.getView().bigLevel.monsterTower.monster6.filters = [];
               this.getView().bigLevel.monsterTower.monster6.mouseEnabled = true;
               this.getView().bigLevel.hunderTower.hunger5.filters = [];
               this.getView().bigLevel.hunderTower.hunger5.mouseEnabled = true;
               this.getView().bigLevel.hunderTower.hunger6.filters = [];
               this.getView().bigLevel.hunderTower.hunger6.mouseEnabled = true;
               this.getView().bigLevel.fiveTower.fiveTower5.filters = [];
               this.getView().bigLevel.fiveTower.fiveTower5.mouseEnabled = true;
               this.getView().bigLevel.fiveTower.fiveTower6.filters = [];
               this.getView().bigLevel.fiveTower.fiveTower6.mouseEnabled = true;
               this.getView().bigLevel.sixTower.sixTower6.filters = [];
               this.getView().bigLevel.sixTower.sixTower6.mouseEnabled = true;
               this.getView().bigLevel.towerLevel1.filters = [];
               this.getView().bigLevel.towerLevel2.filters = [];
               this.getView().bigLevel.towerLevel3.filters = [];
               this.getView().bigLevel.towerLevel4.filters = [];
               this.getView().bigLevel.towerLevel5.filters = [];
               this.getView().bigLevel.towerLevel6.filters = [];
         }
         switch(param1.currentBigLevelData.levelIndex)
         {
            case 1:
               this.getView().bigLevel.redTower.visible = true;
               this.getView().bigLevel.redTower.red1.filters = [];
               this.getView().bigLevel.redTower.red1.mouseEnabled = true;
               this.getView().bigLevel.monsterTower.visible = false;
               this.getView().bigLevel.hunderTower.visible = false;
               this.getView().bigLevel.fourTower.visible = false;
               this.getView().bigLevel.fiveTower.visible = false;
               this.getView().bigLevel.sixTower.visible = false;
               this.getView().bigLevel.redTower.red1.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.redTower.red2.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.redTower.red3.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.redTower.red4.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.redTower.red5.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.redTower.red6.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.redTower.red1.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.redTower.red2.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.redTower.red3.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.redTower.red4.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.redTower.red5.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.redTower.red6.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.redTower.red1.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.redTower.red2.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.redTower.red3.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.redTower.red4.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.redTower.red5.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.redTower.red6.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.redTower.red1.filters = [FilterLib.glow_Ora];
               break;
            case 2:
               this.getView().bigLevel.redTower.visible = false;
               this.getView().bigLevel.monsterTower.visible = true;
               this.getView().bigLevel.monsterTower.monster2.filters = [];
               this.getView().bigLevel.monsterTower.monster2.mouseEnabled = true;
               this.getView().bigLevel.redTower.red2.filters = [];
               this.getView().bigLevel.redTower.red2.mouseEnabled = true;
               this.getView().bigLevel.fourTower.visible = false;
               this.getView().bigLevel.fiveTower.visible = false;
               this.getView().bigLevel.sixTower.visible = false;
               this.getView().bigLevel.monsterTower.monster1.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.monsterTower.monster2.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.monsterTower.monster3.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.monsterTower.monster4.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.monsterTower.monster5.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.monsterTower.monster6.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.monsterTower.monster1.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.monsterTower.monster2.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.monsterTower.monster3.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.monsterTower.monster4.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.monsterTower.monster5.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.monsterTower.monster6.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.monsterTower.monster1.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.monsterTower.monster2.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.monsterTower.monster3.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.monsterTower.monster4.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.monsterTower.monster5.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.monsterTower.monster6.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.hunderTower.visible = false;
               this.getView().bigLevel.monsterTower.monster2.filters = [FilterLib.glow_Ora];
               break;
            case 3:
               this.getView().bigLevel.redTower.visible = false;
               this.getView().bigLevel.monsterTower.visible = false;
               this.getView().bigLevel.hunderTower.visible = true;
               this.getView().bigLevel.fourTower.visible = false;
               this.getView().bigLevel.fiveTower.visible = false;
               this.getView().bigLevel.sixTower.visible = false;
               this.getView().bigLevel.hunderTower.hunger1.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.hunderTower.hunger2.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.hunderTower.hunger3.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.hunderTower.hunger4.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.hunderTower.hunger5.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.hunderTower.hunger6.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.hunderTower.hunger1.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.hunderTower.hunger2.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.hunderTower.hunger3.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.hunderTower.hunger4.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.hunderTower.hunger5.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.hunderTower.hunger6.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.hunderTower.hunger1.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.hunderTower.hunger2.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.hunderTower.hunger3.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.hunderTower.hunger4.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.hunderTower.hunger5.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.hunderTower.hunger6.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.hunderTower.hunger3.filters = [FilterLib.glow_Ora];
               this.getView().bigLevel.hunderTower.hunger3.mouseEnabled = true;
               break;
            case 4:
               this.getView().bigLevel.redTower.visible = false;
               this.getView().bigLevel.monsterTower.visible = false;
               this.getView().bigLevel.hunderTower.visible = false;
               this.getView().bigLevel.fourTower.visible = true;
               this.getView().bigLevel.fiveTower.visible = false;
               this.getView().bigLevel.sixTower.visible = false;
               this.getView().bigLevel.fourTower.hot1.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.fourTower.hot2.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.fourTower.hot3.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.fourTower.hot4.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.fourTower.hot5.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.fourTower.hot6.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.fourTower.hot1.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.fourTower.hot2.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.fourTower.hot3.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.fourTower.hot4.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.fourTower.hot5.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.fourTower.hot6.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.fourTower.hot1.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.fourTower.hot2.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.fourTower.hot3.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.fourTower.hot4.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.fourTower.hot5.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.fourTower.hot6.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.fourTower.hot4.filters = [FilterLib.glow_Ora];
               this.getView().bigLevel.fourTower.hot4.mouseEnabled = true;
               break;
            case 5:
               this.getView().bigLevel.redTower.visible = false;
               this.getView().bigLevel.monsterTower.visible = false;
               this.getView().bigLevel.hunderTower.visible = false;
               this.getView().bigLevel.fourTower.visible = false;
               this.getView().bigLevel.fiveTower.visible = true;
               this.getView().bigLevel.sixTower.visible = false;
               this.getView().bigLevel.fiveTower.fiveTower5.filters = [FilterLib.glow_Ora];
               this.getView().bigLevel.fiveTower.fiveTower1.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.fiveTower.fiveTower2.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.fiveTower.fiveTower3.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.fiveTower.fiveTower4.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.fiveTower.fiveTower5.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.fiveTower.fiveTower6.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.fiveTower.fiveTower1.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.fiveTower.fiveTower2.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.fiveTower.fiveTower3.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.fiveTower.fiveTower4.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.fiveTower.fiveTower5.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.fiveTower.fiveTower6.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.fiveTower.fiveTower1.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.fiveTower.fiveTower2.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.fiveTower.fiveTower3.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.fiveTower.fiveTower4.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.fiveTower.fiveTower5.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.fiveTower.fiveTower6.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               break;
            case 6:
               this.getView().bigLevel.redTower.visible = false;
               this.getView().bigLevel.monsterTower.visible = false;
               this.getView().bigLevel.hunderTower.visible = false;
               this.getView().bigLevel.fourTower.visible = false;
               this.getView().bigLevel.fiveTower.visible = false;
               this.getView().bigLevel.sixTower.visible = true;
               this.getView().bigLevel.sixTower.sixTower6.filters = [FilterLib.glow_Ora];
               this.getView().bigLevel.sixTower.sixTower1.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.sixTower.sixTower2.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.sixTower.sixTower3.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.sixTower.sixTower4.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.sixTower.sixTower5.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.sixTower.sixTower6.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.sixTower.sixTower1.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.sixTower.sixTower2.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.sixTower.sixTower3.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.sixTower.sixTower4.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.sixTower.sixTower5.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.sixTower.sixTower6.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.sixTower.sixTower1.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.sixTower.sixTower2.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.sixTower.sixTower3.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.sixTower.sixTower4.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.sixTower.sixTower5.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.sixTower.sixTower6.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
         }
      }
      
      public function enterBigLevel(param1:Object) : void
      {
         var _loc3_:BigLevelUIOfTowerFight = null;
         switch(param1.currentMaxDeepBigLevelData.levelIndex)
         {
            case 1:
               this.getView().bigLevel.redTower.red2.mouseEnabled = false;
               this.getView().bigLevel.redTower.red3.mouseEnabled = false;
               this.getView().bigLevel.redTower.red4.mouseEnabled = false;
               this.getView().bigLevel.redTower.red5.mouseEnabled = false;
               this.getView().bigLevel.redTower.red6.mouseEnabled = false;
               this.getView().bigLevel.redTower.red2.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red3.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red4.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.towerLevel2.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.towerLevel3.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.towerLevel4.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.towerLevel5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.towerLevel6.filters = [FilterLib.enbaleFilter];
               break;
            case 2:
               this.getView().bigLevel.redTower.red2.filters = [];
               this.getView().bigLevel.redTower.red2.mouseEnabled = true;
               this.getView().bigLevel.redTower.red3.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red3.mouseEnabled = false;
               this.getView().bigLevel.redTower.red4.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red4.mouseEnabled = false;
               this.getView().bigLevel.redTower.red5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red5.mouseEnabled = false;
               this.getView().bigLevel.redTower.red6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red6.mouseEnabled = false;
               this.getView().bigLevel.monsterTower.monster2.filters = [];
               this.getView().bigLevel.monsterTower.monster2.mouseEnabled = true;
               this.getView().bigLevel.monsterTower.monster3.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.monsterTower.monster3.mouseEnabled = false;
               this.getView().bigLevel.monsterTower.monster4.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.monsterTower.monster4.mouseEnabled = false;
               this.getView().bigLevel.monsterTower.monster5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.monsterTower.monster5.mouseEnabled = false;
               this.getView().bigLevel.monsterTower.monster6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.monsterTower.monster6.mouseEnabled = false;
               this.getView().bigLevel.hunderTower.hunger3.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.hunderTower.hunger3.mouseEnabled = false;
               this.getView().bigLevel.hunderTower.hunger4.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.hunderTower.hunger4.mouseEnabled = false;
               this.getView().bigLevel.hunderTower.hunger5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.hunderTower.hunger6.mouseEnabled = false;
               this.getView().bigLevel.hunderTower.hunger6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.hunderTower.hunger5.mouseEnabled = false;
               this.getView().bigLevel.towerLevel2.filters = [];
               this.getView().bigLevel.towerLevel3.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.towerLevel4.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.towerLevel5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.towerLevel6.filters = [FilterLib.enbaleFilter];
               break;
            case 3:
               this.getView().bigLevel.redTower.red1.filters = [];
               this.getView().bigLevel.redTower.red2.filters = [];
               this.getView().bigLevel.redTower.red3.filters = [];
               this.getView().bigLevel.monsterTower.monster1.filters = [];
               this.getView().bigLevel.monsterTower.monster2.filters = [];
               this.getView().bigLevel.monsterTower.monster3.filters = [];
               this.getView().bigLevel.hunderTower.hunger1.filters = [];
               this.getView().bigLevel.hunderTower.hunger1.filters = [];
               this.getView().bigLevel.hunderTower.hunger1.filters = [];
               this.getView().bigLevel.redTower.red3.mouseEnabled = true;
               this.getView().bigLevel.monsterTower.monster3.mouseEnabled = true;
               this.getView().bigLevel.hunderTower.hunger3.mouseEnabled = true;
               this.getView().bigLevel.towerLevel1.filters = [];
               this.getView().bigLevel.towerLevel2.filters = [];
               this.getView().bigLevel.towerLevel3.filters = [];
               this.getView().bigLevel.towerLevel4.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red4.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red4.mouseEnabled = false;
               this.getView().bigLevel.redTower.red5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red5.mouseEnabled = false;
               this.getView().bigLevel.redTower.red6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red6.mouseEnabled = false;
               this.getView().bigLevel.hunderTower.hunger4.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.hunderTower.hunger4.mouseEnabled = false;
               this.getView().bigLevel.hunderTower.hunger5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.hunderTower.hunger5.mouseEnabled = false;
               this.getView().bigLevel.hunderTower.hunger6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.hunderTower.hunger6.mouseEnabled = false;
               this.getView().bigLevel.monsterTower.monster4.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.monsterTower.monster4.mouseEnabled = false;
               this.getView().bigLevel.monsterTower.monster5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.monsterTower.monster5.mouseEnabled = false;
               this.getView().bigLevel.monsterTower.monster6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.monsterTower.monster6.mouseEnabled = false;
            case 4:
               this.getView().bigLevel.redTower.red1.filters = [];
               this.getView().bigLevel.redTower.red2.filters = [];
               this.getView().bigLevel.redTower.red3.filters = [];
               this.getView().bigLevel.monsterTower.monster1.filters = [];
               this.getView().bigLevel.monsterTower.monster2.filters = [];
               this.getView().bigLevel.monsterTower.monster3.filters = [];
               this.getView().bigLevel.hunderTower.hunger1.filters = [];
               this.getView().bigLevel.hunderTower.hunger1.filters = [];
               this.getView().bigLevel.hunderTower.hunger1.filters = [];
               this.getView().bigLevel.redTower.red3.mouseEnabled = true;
               this.getView().bigLevel.monsterTower.monster3.mouseEnabled = true;
               this.getView().bigLevel.hunderTower.hunger3.mouseEnabled = true;
               this.getView().bigLevel.towerLevel1.filters = [];
               this.getView().bigLevel.towerLevel2.filters = [];
               this.getView().bigLevel.towerLevel3.filters = [];
               this.getView().bigLevel.redTower.red4.filters = [];
               this.getView().bigLevel.redTower.red4.mouseEnabled = true;
               this.getView().bigLevel.monsterTower.monster4.filters = [];
               this.getView().bigLevel.monsterTower.monster4.mouseEnabled = true;
               this.getView().bigLevel.hunderTower.hunger4.filters = [];
               this.getView().bigLevel.hunderTower.hunger4.mouseEnabled = true;
               this.getView().bigLevel.towerLevel4.filters = [];
               this.getView().bigLevel.redTower.red5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red5.mouseEnabled = false;
               this.getView().bigLevel.redTower.red6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red6.mouseEnabled = false;
               this.getView().bigLevel.hunderTower.hunger5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.hunderTower.hunger5.mouseEnabled = false;
               this.getView().bigLevel.hunderTower.hunger6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.hunderTower.hunger6.mouseEnabled = false;
               this.getView().bigLevel.monsterTower.monster5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.monsterTower.monster5.mouseEnabled = false;
               this.getView().bigLevel.monsterTower.monster6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.monsterTower.monster6.mouseEnabled = false;
               this.getView().bigLevel.fourTower.hot5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.fourTower.hot5.mouseEnabled = false;
               this.getView().bigLevel.fourTower.hot6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.fourTower.hot6.mouseEnabled = false;
               break;
            case 5:
               this.getView().bigLevel.redTower.red1.filters = [];
               this.getView().bigLevel.redTower.red2.filters = [];
               this.getView().bigLevel.redTower.red3.filters = [];
               this.getView().bigLevel.redTower.red4.filters = [];
               this.getView().bigLevel.monsterTower.monster1.filters = [];
               this.getView().bigLevel.monsterTower.monster2.filters = [];
               this.getView().bigLevel.monsterTower.monster3.filters = [];
               this.getView().bigLevel.monsterTower.monster4.filters = [];
               this.getView().bigLevel.hunderTower.hunger1.filters = [];
               this.getView().bigLevel.hunderTower.hunger2.filters = [];
               this.getView().bigLevel.hunderTower.hunger3.filters = [];
               this.getView().bigLevel.hunderTower.hunger4.filters = [];
               this.getView().bigLevel.fourTower.hot5.filters = [];
               this.getView().bigLevel.fourTower.hot5.mouseEnabled = true;
               this.getView().bigLevel.fourTower.hot6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.fourTower.hot6.mouseEnabled = false;
               this.getView().bigLevel.redTower.red5.filters = [];
               this.getView().bigLevel.redTower.red5.mouseEnabled = true;
               this.getView().bigLevel.redTower.red6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red6.mouseEnabled = false;
               this.getView().bigLevel.monsterTower.monster5.filters = [];
               this.getView().bigLevel.monsterTower.monster5.mouseEnabled = true;
               this.getView().bigLevel.monsterTower.monster6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.monsterTower.monster6.mouseEnabled = false;
               this.getView().bigLevel.hunderTower.hunger5.filters = [];
               this.getView().bigLevel.hunderTower.hunger5.mouseEnabled = true;
               this.getView().bigLevel.hunderTower.hunger6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.hunderTower.hunger6.mouseEnabled = false;
               this.getView().bigLevel.fiveTower.fiveTower5.filters = [];
               this.getView().bigLevel.fiveTower.fiveTower5.mouseEnabled = true;
               this.getView().bigLevel.fiveTower.fiveTower6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.fiveTower.fiveTower6.mouseEnabled = false;
               this.getView().bigLevel.towerLevel1.filters = [];
               this.getView().bigLevel.towerLevel2.filters = [];
               this.getView().bigLevel.towerLevel3.filters = [];
               this.getView().bigLevel.towerLevel4.filters = [];
               this.getView().bigLevel.towerLevel5.filters = [];
               this.getView().bigLevel.towerLevel6.filters = [FilterLib.enbaleFilter];
               break;
            case 6:
               this.getView().bigLevel.redTower.red1.filters = [];
               this.getView().bigLevel.redTower.red2.filters = [];
               this.getView().bigLevel.redTower.red3.filters = [];
               this.getView().bigLevel.redTower.red4.filters = [];
               this.getView().bigLevel.monsterTower.monster1.filters = [];
               this.getView().bigLevel.monsterTower.monster2.filters = [];
               this.getView().bigLevel.monsterTower.monster3.filters = [];
               this.getView().bigLevel.monsterTower.monster4.filters = [];
               this.getView().bigLevel.hunderTower.hunger1.filters = [];
               this.getView().bigLevel.hunderTower.hunger2.filters = [];
               this.getView().bigLevel.hunderTower.hunger3.filters = [];
               this.getView().bigLevel.hunderTower.hunger4.filters = [];
               this.getView().bigLevel.fourTower.hot5.filters = [];
               this.getView().bigLevel.fourTower.hot5.mouseEnabled = true;
               this.getView().bigLevel.fourTower.hot6.filters = [];
               this.getView().bigLevel.fourTower.hot6.mouseEnabled = true;
               this.getView().bigLevel.redTower.red5.filters = [];
               this.getView().bigLevel.redTower.red5.mouseEnabled = true;
               this.getView().bigLevel.redTower.red6.filters = [];
               this.getView().bigLevel.redTower.red6.mouseEnabled = true;
               this.getView().bigLevel.monsterTower.monster5.filters = [];
               this.getView().bigLevel.monsterTower.monster5.mouseEnabled = true;
               this.getView().bigLevel.monsterTower.monster6.filters = [];
               this.getView().bigLevel.monsterTower.monster6.mouseEnabled = true;
               this.getView().bigLevel.hunderTower.hunger5.filters = [];
               this.getView().bigLevel.hunderTower.hunger5.mouseEnabled = true;
               this.getView().bigLevel.hunderTower.hunger6.filters = [];
               this.getView().bigLevel.hunderTower.hunger6.mouseEnabled = true;
               this.getView().bigLevel.fiveTower.fiveTower5.filters = [];
               this.getView().bigLevel.fiveTower.fiveTower5.mouseEnabled = true;
               this.getView().bigLevel.fiveTower.fiveTower6.filters = [];
               this.getView().bigLevel.fiveTower.fiveTower6.mouseEnabled = true;
               this.getView().bigLevel.sixTower.sixTower6.filters = [];
               this.getView().bigLevel.sixTower.sixTower6.mouseEnabled = true;
               this.getView().bigLevel.towerLevel1.filters = [];
               this.getView().bigLevel.towerLevel2.filters = [];
               this.getView().bigLevel.towerLevel3.filters = [];
               this.getView().bigLevel.towerLevel4.filters = [];
               this.getView().bigLevel.towerLevel5.filters = [];
               this.getView().bigLevel.towerLevel6.filters = [];
         }
         switch(param1.currentBigLevelData.levelIndex)
         {
            case 1:
               this.getView().bigLevel.redTower.visible = true;
               this.getView().bigLevel.redTower.red1.filters = [];
               this.getView().bigLevel.redTower.red1.mouseEnabled = true;
               this.getView().bigLevel.monsterTower.visible = false;
               this.getView().bigLevel.hunderTower.visible = false;
               this.getView().bigLevel.fourTower.visible = false;
               this.getView().bigLevel.fiveTower.visible = false;
               this.getView().bigLevel.sixTower.visible = false;
               this.getView().bigLevel.redTower.red1.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.redTower.red2.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.redTower.red3.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.redTower.red4.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.redTower.red5.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.redTower.red6.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.redTower.red1.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.redTower.red2.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.redTower.red3.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.redTower.red4.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.redTower.red5.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.redTower.red6.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.redTower.red1.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.redTower.red2.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.redTower.red3.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.redTower.red4.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.redTower.red5.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.redTower.red6.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.redTower.red1.filters = [FilterLib.glow_Ora];
               break;
            case 2:
               this.getView().bigLevel.redTower.visible = false;
               this.getView().bigLevel.monsterTower.visible = true;
               this.getView().bigLevel.monsterTower.monster2.filters = [];
               this.getView().bigLevel.monsterTower.monster2.mouseEnabled = true;
               this.getView().bigLevel.redTower.red2.filters = [];
               this.getView().bigLevel.redTower.red2.mouseEnabled = true;
               this.getView().bigLevel.fourTower.visible = false;
               this.getView().bigLevel.fiveTower.visible = false;
               this.getView().bigLevel.sixTower.visible = false;
               this.getView().bigLevel.monsterTower.monster1.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.monsterTower.monster2.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.monsterTower.monster3.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.monsterTower.monster4.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.monsterTower.monster5.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.monsterTower.monster6.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.monsterTower.monster1.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.monsterTower.monster2.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.monsterTower.monster3.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.monsterTower.monster4.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.monsterTower.monster5.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.monsterTower.monster6.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.monsterTower.monster1.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.monsterTower.monster2.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.monsterTower.monster3.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.monsterTower.monster4.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.monsterTower.monster5.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.monsterTower.monster6.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.hunderTower.visible = false;
               this.getView().bigLevel.monsterTower.monster2.filters = [FilterLib.glow_Ora];
               break;
            case 3:
               this.getView().bigLevel.redTower.visible = false;
               this.getView().bigLevel.monsterTower.visible = false;
               this.getView().bigLevel.hunderTower.visible = true;
               this.getView().bigLevel.fourTower.visible = false;
               this.getView().bigLevel.fiveTower.visible = false;
               this.getView().bigLevel.sixTower.visible = false;
               this.getView().bigLevel.hunderTower.hunger1.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.hunderTower.hunger2.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.hunderTower.hunger3.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.hunderTower.hunger4.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.hunderTower.hunger5.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.hunderTower.hunger6.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.hunderTower.hunger1.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.hunderTower.hunger2.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.hunderTower.hunger3.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.hunderTower.hunger4.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.hunderTower.hunger5.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.hunderTower.hunger6.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.hunderTower.hunger1.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.hunderTower.hunger2.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.hunderTower.hunger3.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.hunderTower.hunger4.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.hunderTower.hunger5.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.hunderTower.hunger6.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.hunderTower.hunger3.filters = [FilterLib.glow_Ora];
               this.getView().bigLevel.hunderTower.hunger3.mouseEnabled = true;
               break;
            case 4:
               this.getView().bigLevel.redTower.visible = false;
               this.getView().bigLevel.monsterTower.visible = false;
               this.getView().bigLevel.hunderTower.visible = false;
               this.getView().bigLevel.fourTower.visible = true;
               this.getView().bigLevel.fiveTower.visible = false;
               this.getView().bigLevel.sixTower.visible = false;
               this.getView().bigLevel.fourTower.hot1.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.fourTower.hot2.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.fourTower.hot3.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.fourTower.hot4.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.fourTower.hot5.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.fourTower.hot6.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.fourTower.hot1.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.fourTower.hot2.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.fourTower.hot3.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.fourTower.hot4.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.fourTower.hot5.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.fourTower.hot6.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.fourTower.hot1.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.fourTower.hot2.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.fourTower.hot3.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.fourTower.hot4.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.fourTower.hot5.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.fourTower.hot6.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.fourTower.hot4.filters = [FilterLib.glow_Ora];
               this.getView().bigLevel.fourTower.hot4.mouseEnabled = true;
               break;
            case 5:
               this.getView().bigLevel.redTower.visible = false;
               this.getView().bigLevel.monsterTower.visible = false;
               this.getView().bigLevel.hunderTower.visible = false;
               this.getView().bigLevel.fourTower.visible = false;
               this.getView().bigLevel.fiveTower.visible = true;
               this.getView().bigLevel.sixTower.visible = false;
               this.getView().bigLevel.fiveTower.fiveTower5.filters = [FilterLib.glow_Ora];
               this.getView().bigLevel.fiveTower.fiveTower1.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.fiveTower.fiveTower2.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.fiveTower.fiveTower3.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.fiveTower.fiveTower4.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.fiveTower.fiveTower5.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.fiveTower.fiveTower6.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.fiveTower.fiveTower1.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.fiveTower.fiveTower2.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.fiveTower.fiveTower3.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.fiveTower.fiveTower4.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.fiveTower.fiveTower5.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.fiveTower.fiveTower6.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.fiveTower.fiveTower1.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.fiveTower.fiveTower2.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.fiveTower.fiveTower3.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.fiveTower.fiveTower4.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.fiveTower.fiveTower5.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.fiveTower.fiveTower6.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               break;
            case 6:
               this.getView().bigLevel.redTower.visible = false;
               this.getView().bigLevel.monsterTower.visible = false;
               this.getView().bigLevel.hunderTower.visible = false;
               this.getView().bigLevel.fourTower.visible = false;
               this.getView().bigLevel.fiveTower.visible = false;
               this.getView().bigLevel.sixTower.visible = true;
               this.getView().bigLevel.sixTower.sixTower6.filters = [FilterLib.glow_Ora];
               this.getView().bigLevel.sixTower.sixTower1.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.sixTower.sixTower2.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.sixTower.sixTower3.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.sixTower.sixTower4.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.sixTower.sixTower5.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.sixTower.sixTower6.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.sixTower.sixTower1.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.sixTower.sixTower2.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.sixTower.sixTower3.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.sixTower.sixTower4.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.sixTower.sixTower5.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.sixTower.sixTower6.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.sixTower.sixTower1.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.sixTower.sixTower2.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.sixTower.sixTower3.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.sixTower.sixTower4.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.sixTower.sixTower5.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.sixTower.sixTower6.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
         }
         var _loc2_:int = 0;
         while(_loc2_ < 3)
         {
            _loc3_ = new BigLevelUIOfTowerFight();
            _loc3_.x = 150;
            _loc3_.y = 180 + 77 * _loc2_;
            _loc3_.setInfo(param1.bigLevelList[_loc2_]);
            this.getView().addChild(_loc3_);
            _loc2_++;
         }
      }
      
      private function onComplete() : void
      {
         if(this.getView().hideLevelMc)
         {
            this.getView().hideLevelMc.addFrameScript(this.getView().hideLevelMc.totalFrames - 1,null);
            this.getView().hideLevelMc.gotoAndStop(1);
            this.getView().hideLevelMc.visible = false;
         }
      }
      
      private function onFrame1() : void
      {
         if(this.getView().oneTower)
         {
            this.getView().oneTower.addFrameScript(this.getView().oneTower.totalFrames - 1,null);
            this.getView().oneTower.stop();
            this.getView().oneTower.visible = false;
            this.getView().removeChild(this.getView().oneTower);
            this.getView().oneTower = null;
         }
      }
      
      private function onFrame2() : void
      {
         if(this.getView().twoTower)
         {
            this.getView().twoTower.addFrameScript(this.getView().twoTower.totalFrames - 1,null);
            this.getView().twoTower.stop();
            this.getView().twoTower.visible = false;
            this.getView().removeChild(this.getView().twoTower);
            this.getView().twoTower = null;
         }
      }
      
      private function onFrame3() : void
      {
         if(this.getView().threeTower)
         {
            this.getView().threeTower.addFrameScript(this.getView().threeTower.totalFrames - 1,null);
            this.getView().threeTower.stop();
            this.getView().threeTower.visible = false;
            this.getView().removeChild(this.getView().threeTower);
            this.getView().threeTower = null;
         }
      }
      
      private function onFrame4() : void
      {
         if(this.getView().fourTower)
         {
            this.getView().fourTower.addFrameScript(this.getView().fourTower.totalFrames - 1,null);
            this.getView().fourTower.stop();
            this.getView().fourTower.visible = false;
            this.getView().removeChild(this.getView().fourTower);
            this.getView().fourTower = null;
         }
      }
      
      private function onFrame() : void
      {
         if(this.getView().passLevel1Effect)
         {
            this.getView().passLevel1Effect.addFrameScript(this.getView().passLevel1Effect.totalFrames - 1,null);
            this.getView().passLevel1Effect.stop();
            this.getView().passLevel1Effect.visible = false;
            this.getView().removeChild(this.getView().passLevel1Effect);
            this.getView().passLevel1Effect = null;
         }
         if(this.getView().passLevel2Effect)
         {
            this.getView().passLevel2Effect.addFrameScript(this.getView().passLevel2Effect.totalFrames - 1,null);
            this.getView().passLevel2Effect.stop();
            this.getView().passLevel2Effect.visible = false;
            this.getView().removeChild(this.getView().passLevel2Effect);
            this.getView().passLevel2Effect = null;
         }
         if(this.getView().passLevel3Effect)
         {
            this.getView().passLevel3Effect.addFrameScript(this.getView().passLevel3Effect.totalFrames - 1,null);
            this.getView().passLevel3Effect.stop();
            this.getView().passLevel3Effect.visible = false;
            this.getView().removeChild(this.getView().passLevel3Effect);
            this.getView().passLevel3Effect = null;
         }
         if(this.getView().passLevel4Effect)
         {
            this.getView().passLevel4Effect.addFrameScript(this.getView().passLevel4Effect.totalFrames - 1,null);
            this.getView().passLevel4Effect.stop();
            this.getView().passLevel4Effect.visible = false;
            this.getView().removeChild(this.getView().passLevel4Effect);
            this.getView().passLevel4Effect = null;
         }
         if(this.getView().passLevel5Effect)
         {
            this.getView().passLevel5Effect.addFrameScript(this.getView().passLevel5Effect.totalFrames - 1,null);
            this.getView().passLevel5Effect.stop();
            this.getView().passLevel5Effect.visible = false;
            this.getView().removeChild(this.getView().passLevel5Effect);
            this.getView().passLevel5Effect = null;
         }
      }
      
      public function delHide(param1:Object) : void
      {
         var _loc2_:BigLevelData = param1 as BigLevelData;
         switch(_loc2_.levelIndex)
         {
            case 1:
               this.getView().hideBtn1.visible = false;
               break;
            case 2:
               this.getView().hideBtn2.visible = false;
               break;
            case 3:
               this.getView().hideBtn3.visible = false;
               break;
            case 4:
               this.getView().hideBtn4.visible = false;
               break;
            case 5:
               this.getView().hideBtn5.visible = false;
         }
      }
      
      public function unlockHide(param1:Object) : void
      {
         var _loc2_:BigLevelData = param1 as BigLevelData;
         switch(_loc2_.levelIndex)
         {
            case 1:
               this.getView().hideLevelMc.visible = true;
               this.getView().hideLevelMc.play();
               this.getView().hideLevelMc.addFrameScript(this.getView().hideLevelMc.totalFrames - 1,this.onComplete);
               this.getView().hideBtn1.visible = true;
               this.hide1ID = _loc2_.id;
               this.getView().hideLevelMc.x = this.getView().hideBtn1.x + 28;
               this.getView().hideLevelMc.y = this.getView().hideBtn1.y + 12;
               this.getView().hideBtn1.addEventListener(MouseEvent.CLICK,this.onHideBtn);
               break;
            case 2:
               this.getView().hideLevelMc.visible = true;
               this.getView().hideLevelMc.play();
               this.getView().hideLevelMc.addFrameScript(this.getView().hideLevelMc.totalFrames - 1,this.onComplete);
               this.getView().hideBtn2.visible = true;
               this.hide2ID = _loc2_.id;
               this.getView().hideLevelMc.x = this.getView().hideBtn2.x + 28;
               this.getView().hideLevelMc.y = this.getView().hideBtn2.y + 12;
               this.getView().hideBtn2.addEventListener(MouseEvent.CLICK,this.onHideBtn1);
               break;
            case 3:
               this.getView().hideLevelMc.visible = true;
               this.getView().hideLevelMc.play();
               this.getView().hideLevelMc.addFrameScript(this.getView().hideLevelMc.totalFrames - 1,this.onComplete);
               this.getView().hideBtn3.visible = true;
               this.hide3ID = _loc2_.id;
               this.getView().hideLevelMc.x = this.getView().hideBtn3.x + 28;
               this.getView().hideLevelMc.y = this.getView().hideBtn3.y + 12;
               this.getView().hideBtn3.addEventListener(MouseEvent.CLICK,this.onHideBtn2);
               break;
            case 4:
               this.getView().hideLevelMc.visible = true;
               this.getView().hideLevelMc.play();
               this.getView().hideLevelMc.addFrameScript(this.getView().hideLevelMc.totalFrames - 1,this.onComplete);
               this.getView().hideBtn4.visible = true;
               this.hide4ID = _loc2_.id;
               this.getView().hideLevelMc.x = this.getView().hideBtn4.x + 28;
               this.getView().hideLevelMc.y = this.getView().hideBtn4.y + 12;
               this.getView().hideBtn4.addEventListener(MouseEvent.CLICK,this.onHideBtn3);
               break;
            case 5:
               this.getView().hideLevelMc.visible = true;
               this.getView().hideLevelMc.play();
               this.getView().hideLevelMc.addFrameScript(this.getView().hideLevelMc.totalFrames - 1,this.onComplete);
               this.getView().hideBtn5.visible = true;
               this.hide5ID = _loc2_.id;
               this.getView().hideLevelMc.x = this.getView().hideBtn5.x + 28;
               this.getView().hideLevelMc.y = this.getView().hideBtn5.y + 12;
               this.getView().hideBtn5.addEventListener(MouseEvent.CLICK,this.onHideBtn4);
         }
      }
      
      private function onHideBtn1(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         sendNotification(TowerFightNotifications.CHACK_HIDE_TOWER_FIGHT_LEVEL,this.hide2ID);
      }
      
      private function onHideBtn2(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         sendNotification(TowerFightNotifications.CHACK_HIDE_TOWER_FIGHT_LEVEL,this.hide3ID);
      }
      
      private function onHideBtn(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         sendNotification(TowerFightNotifications.CHACK_HIDE_TOWER_FIGHT_LEVEL,this.hide1ID);
      }
      
      private function onHideBtn3(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         sendNotification(TowerFightNotifications.CHACK_HIDE_TOWER_FIGHT_LEVEL,this.hide4ID);
      }
      
      private function onHideBtn4(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         sendNotification(TowerFightNotifications.CHACK_HIDE_TOWER_FIGHT_LEVEL,this.hide5ID);
      }
      
      public function intBigLevel(param1:Object, param2:UISprite = null) : void
      {
         var _loc5_:int = 0;
         var _loc8_:BigLevelUIOfTowerFight = null;
         var _loc9_:int = 0;
         var _loc10_:Slot = null;
         var _loc3_:Object = param1.bigLevelList;
         var _loc4_:Object = param1.currentBigLevelData;
         switch(param1.currentMaxDeepBigLevelData.levelIndex)
         {
            case 1:
               this.getView().bigLevel.redTower.red2.mouseEnabled = false;
               this.getView().bigLevel.redTower.red3.mouseEnabled = false;
               this.getView().bigLevel.redTower.red4.mouseEnabled = false;
               this.getView().bigLevel.redTower.red5.mouseEnabled = false;
               this.getView().bigLevel.redTower.red6.mouseEnabled = false;
               this.getView().bigLevel.redTower.red2.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red3.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red4.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.towerLevel2.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.towerLevel3.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.towerLevel4.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.towerLevel5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.towerLevel6.filters = [FilterLib.enbaleFilter];
               break;
            case 2:
               this.getView().bigLevel.redTower.red2.filters = [];
               this.getView().bigLevel.redTower.red2.mouseEnabled = true;
               this.getView().bigLevel.redTower.red3.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red3.mouseEnabled = false;
               this.getView().bigLevel.redTower.red4.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red4.mouseEnabled = false;
               this.getView().bigLevel.redTower.red5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red5.mouseEnabled = false;
               this.getView().bigLevel.redTower.red6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red6.mouseEnabled = false;
               this.getView().bigLevel.monsterTower.monster2.filters = [];
               this.getView().bigLevel.monsterTower.monster2.mouseEnabled = true;
               this.getView().bigLevel.monsterTower.monster3.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.monsterTower.monster3.mouseEnabled = false;
               this.getView().bigLevel.monsterTower.monster4.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.monsterTower.monster4.mouseEnabled = false;
               this.getView().bigLevel.monsterTower.monster5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.monsterTower.monster5.mouseEnabled = false;
               this.getView().bigLevel.monsterTower.monster6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.monsterTower.monster6.mouseEnabled = false;
               this.getView().bigLevel.hunderTower.hunger3.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.hunderTower.hunger3.mouseEnabled = false;
               this.getView().bigLevel.hunderTower.hunger4.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.hunderTower.hunger4.mouseEnabled = false;
               this.getView().bigLevel.hunderTower.hunger5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.hunderTower.hunger6.mouseEnabled = false;
               this.getView().bigLevel.hunderTower.hunger6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.hunderTower.hunger5.mouseEnabled = false;
               this.getView().bigLevel.towerLevel2.filters = [];
               this.getView().bigLevel.towerLevel3.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.towerLevel4.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.towerLevel5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.towerLevel6.filters = [FilterLib.enbaleFilter];
               break;
            case 3:
               this.getView().bigLevel.redTower.red1.filters = [];
               this.getView().bigLevel.redTower.red2.filters = [];
               this.getView().bigLevel.redTower.red3.filters = [];
               this.getView().bigLevel.monsterTower.monster1.filters = [];
               this.getView().bigLevel.monsterTower.monster2.filters = [];
               this.getView().bigLevel.monsterTower.monster3.filters = [];
               this.getView().bigLevel.hunderTower.hunger1.filters = [];
               this.getView().bigLevel.hunderTower.hunger1.filters = [];
               this.getView().bigLevel.hunderTower.hunger1.filters = [];
               this.getView().bigLevel.redTower.red3.mouseEnabled = true;
               this.getView().bigLevel.monsterTower.monster3.mouseEnabled = true;
               this.getView().bigLevel.hunderTower.hunger3.mouseEnabled = true;
               this.getView().bigLevel.towerLevel1.filters = [];
               this.getView().bigLevel.towerLevel2.filters = [];
               this.getView().bigLevel.towerLevel3.filters = [];
               this.getView().bigLevel.towerLevel4.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red4.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red4.mouseEnabled = false;
               this.getView().bigLevel.redTower.red5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red5.mouseEnabled = false;
               this.getView().bigLevel.redTower.red6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red6.mouseEnabled = false;
               this.getView().bigLevel.hunderTower.hunger4.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.hunderTower.hunger4.mouseEnabled = false;
               this.getView().bigLevel.hunderTower.hunger5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.hunderTower.hunger5.mouseEnabled = false;
               this.getView().bigLevel.hunderTower.hunger6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.hunderTower.hunger6.mouseEnabled = false;
               this.getView().bigLevel.monsterTower.monster4.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.monsterTower.monster4.mouseEnabled = false;
               this.getView().bigLevel.monsterTower.monster5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.monsterTower.monster5.mouseEnabled = false;
               this.getView().bigLevel.monsterTower.monster6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.monsterTower.monster6.mouseEnabled = false;
               break;
            case 4:
               this.getView().bigLevel.redTower.red1.filters = [];
               this.getView().bigLevel.redTower.red2.filters = [];
               this.getView().bigLevel.redTower.red3.filters = [];
               this.getView().bigLevel.monsterTower.monster1.filters = [];
               this.getView().bigLevel.monsterTower.monster2.filters = [];
               this.getView().bigLevel.monsterTower.monster3.filters = [];
               this.getView().bigLevel.hunderTower.hunger1.filters = [];
               this.getView().bigLevel.hunderTower.hunger1.filters = [];
               this.getView().bigLevel.hunderTower.hunger1.filters = [];
               this.getView().bigLevel.redTower.red3.mouseEnabled = true;
               this.getView().bigLevel.monsterTower.monster3.mouseEnabled = true;
               this.getView().bigLevel.hunderTower.hunger3.mouseEnabled = true;
               this.getView().bigLevel.towerLevel1.filters = [];
               this.getView().bigLevel.towerLevel2.filters = [];
               this.getView().bigLevel.towerLevel3.filters = [];
               this.getView().bigLevel.redTower.red4.filters = [];
               this.getView().bigLevel.redTower.red4.mouseEnabled = true;
               this.getView().bigLevel.monsterTower.monster4.filters = [];
               this.getView().bigLevel.monsterTower.monster4.mouseEnabled = true;
               this.getView().bigLevel.hunderTower.hunger4.filters = [];
               this.getView().bigLevel.hunderTower.hunger4.mouseEnabled = true;
               this.getView().bigLevel.towerLevel4.filters = [];
               this.getView().bigLevel.redTower.red5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red5.mouseEnabled = false;
               this.getView().bigLevel.redTower.red6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red6.mouseEnabled = false;
               this.getView().bigLevel.hunderTower.hunger5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.hunderTower.hunger5.mouseEnabled = false;
               this.getView().bigLevel.hunderTower.hunger6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.hunderTower.hunger6.mouseEnabled = false;
               this.getView().bigLevel.monsterTower.monster5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.monsterTower.monster5.mouseEnabled = false;
               this.getView().bigLevel.monsterTower.monster6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.monsterTower.monster6.mouseEnabled = false;
               this.getView().bigLevel.fourTower.hot5.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.fourTower.hot5.mouseEnabled = false;
               this.getView().bigLevel.fourTower.hot6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.fourTower.hot6.mouseEnabled = false;
               break;
            case 5:
               this.getView().bigLevel.redTower.red1.filters = [];
               this.getView().bigLevel.redTower.red2.filters = [];
               this.getView().bigLevel.redTower.red3.filters = [];
               this.getView().bigLevel.redTower.red4.filters = [];
               this.getView().bigLevel.monsterTower.monster1.filters = [];
               this.getView().bigLevel.monsterTower.monster2.filters = [];
               this.getView().bigLevel.monsterTower.monster3.filters = [];
               this.getView().bigLevel.monsterTower.monster4.filters = [];
               this.getView().bigLevel.hunderTower.hunger1.filters = [];
               this.getView().bigLevel.hunderTower.hunger2.filters = [];
               this.getView().bigLevel.hunderTower.hunger3.filters = [];
               this.getView().bigLevel.hunderTower.hunger4.filters = [];
               this.getView().bigLevel.fourTower.hot5.filters = [];
               this.getView().bigLevel.fourTower.hot5.mouseEnabled = true;
               this.getView().bigLevel.fourTower.hot6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.fourTower.hot6.mouseEnabled = false;
               this.getView().bigLevel.redTower.red5.filters = [];
               this.getView().bigLevel.redTower.red5.mouseEnabled = true;
               this.getView().bigLevel.redTower.red6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.redTower.red6.mouseEnabled = false;
               this.getView().bigLevel.monsterTower.monster5.filters = [];
               this.getView().bigLevel.monsterTower.monster5.mouseEnabled = true;
               this.getView().bigLevel.monsterTower.monster6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.monsterTower.monster6.mouseEnabled = false;
               this.getView().bigLevel.hunderTower.hunger5.filters = [];
               this.getView().bigLevel.hunderTower.hunger5.mouseEnabled = true;
               this.getView().bigLevel.hunderTower.hunger6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.hunderTower.hunger6.mouseEnabled = false;
               this.getView().bigLevel.fiveTower.fiveTower5.filters = [];
               this.getView().bigLevel.fiveTower.fiveTower5.mouseEnabled = true;
               this.getView().bigLevel.fiveTower.fiveTower6.filters = [FilterLib.enbaleFilter];
               this.getView().bigLevel.fiveTower.fiveTower6.mouseEnabled = false;
               this.getView().bigLevel.towerLevel1.filters = [];
               this.getView().bigLevel.towerLevel2.filters = [];
               this.getView().bigLevel.towerLevel3.filters = [];
               this.getView().bigLevel.towerLevel4.filters = [];
               this.getView().bigLevel.towerLevel5.filters = [];
               this.getView().bigLevel.towerLevel6.filters = [FilterLib.enbaleFilter];
               break;
            case 6:
               this.getView().bigLevel.redTower.red1.filters = [];
               this.getView().bigLevel.redTower.red2.filters = [];
               this.getView().bigLevel.redTower.red3.filters = [];
               this.getView().bigLevel.redTower.red4.filters = [];
               this.getView().bigLevel.monsterTower.monster1.filters = [];
               this.getView().bigLevel.monsterTower.monster2.filters = [];
               this.getView().bigLevel.monsterTower.monster3.filters = [];
               this.getView().bigLevel.monsterTower.monster4.filters = [];
               this.getView().bigLevel.hunderTower.hunger1.filters = [];
               this.getView().bigLevel.hunderTower.hunger2.filters = [];
               this.getView().bigLevel.hunderTower.hunger3.filters = [];
               this.getView().bigLevel.hunderTower.hunger4.filters = [];
               this.getView().bigLevel.fourTower.hot5.filters = [];
               this.getView().bigLevel.fourTower.hot5.mouseEnabled = true;
               this.getView().bigLevel.fourTower.hot6.filters = [];
               this.getView().bigLevel.fourTower.hot6.mouseEnabled = true;
               this.getView().bigLevel.redTower.red5.filters = [];
               this.getView().bigLevel.redTower.red5.mouseEnabled = true;
               this.getView().bigLevel.redTower.red6.filters = [];
               this.getView().bigLevel.redTower.red6.mouseEnabled = true;
               this.getView().bigLevel.monsterTower.monster5.filters = [];
               this.getView().bigLevel.monsterTower.monster5.mouseEnabled = true;
               this.getView().bigLevel.monsterTower.monster6.filters = [];
               this.getView().bigLevel.monsterTower.monster6.mouseEnabled = true;
               this.getView().bigLevel.hunderTower.hunger5.filters = [];
               this.getView().bigLevel.hunderTower.hunger5.mouseEnabled = true;
               this.getView().bigLevel.hunderTower.hunger6.filters = [];
               this.getView().bigLevel.hunderTower.hunger6.mouseEnabled = true;
               this.getView().bigLevel.fiveTower.fiveTower5.filters = [];
               this.getView().bigLevel.fiveTower.fiveTower5.mouseEnabled = true;
               this.getView().bigLevel.fiveTower.fiveTower6.filters = [];
               this.getView().bigLevel.fiveTower.fiveTower6.mouseEnabled = true;
               this.getView().bigLevel.sixTower.sixTower6.filters = [];
               this.getView().bigLevel.sixTower.sixTower6.mouseEnabled = true;
               this.getView().bigLevel.towerLevel1.filters = [];
               this.getView().bigLevel.towerLevel2.filters = [];
               this.getView().bigLevel.towerLevel3.filters = [];
               this.getView().bigLevel.towerLevel4.filters = [];
               this.getView().bigLevel.towerLevel5.filters = [];
               this.getView().bigLevel.towerLevel6.filters = [];
         }
         switch(_loc4_.levelIndex)
         {
            case 1:
               this.getView().bigLevel.redTower.visible = true;
               this.getView().bigLevel.redTower.red1.filters = [];
               this.getView().bigLevel.redTower.red1.mouseEnabled = true;
               this.getView().bigLevel.monsterTower.visible = false;
               this.getView().bigLevel.hunderTower.visible = false;
               this.getView().bigLevel.fourTower.visible = false;
               this.getView().bigLevel.fiveTower.visible = false;
               this.getView().bigLevel.sixTower.visible = false;
               this.getView().bigLevel.redTower.red1.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.redTower.red2.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.redTower.red3.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.redTower.red4.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.redTower.red5.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.redTower.red6.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.redTower.red1.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.redTower.red2.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.redTower.red3.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.redTower.red4.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.redTower.red5.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.redTower.red6.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.redTower.red1.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.redTower.red2.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.redTower.red3.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.redTower.red4.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.redTower.red5.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.redTower.red6.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.redTower.red1.filters = [FilterLib.glow_Ora];
               break;
            case 2:
               this.getView().bigLevel.redTower.visible = false;
               this.getView().bigLevel.monsterTower.visible = true;
               this.getView().bigLevel.monsterTower.monster2.filters = [];
               this.getView().bigLevel.monsterTower.monster2.mouseEnabled = true;
               this.getView().bigLevel.redTower.red2.filters = [];
               this.getView().bigLevel.redTower.red2.mouseEnabled = true;
               this.getView().bigLevel.fourTower.visible = false;
               this.getView().bigLevel.fiveTower.visible = false;
               this.getView().bigLevel.sixTower.visible = false;
               this.getView().bigLevel.monsterTower.monster1.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.monsterTower.monster2.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.monsterTower.monster3.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.monsterTower.monster4.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.monsterTower.monster5.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.monsterTower.monster6.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.monsterTower.monster1.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.monsterTower.monster2.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.monsterTower.monster3.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.monsterTower.monster4.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.monsterTower.monster5.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.monsterTower.monster6.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.monsterTower.monster1.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.monsterTower.monster2.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.monsterTower.monster3.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.monsterTower.monster4.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.monsterTower.monster5.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.monsterTower.monster6.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.hunderTower.visible = false;
               this.getView().bigLevel.monsterTower.monster2.filters = [FilterLib.glow_Ora];
               break;
            case 3:
               this.getView().bigLevel.redTower.visible = false;
               this.getView().bigLevel.monsterTower.visible = false;
               this.getView().bigLevel.hunderTower.visible = true;
               this.getView().bigLevel.fourTower.visible = false;
               this.getView().bigLevel.fiveTower.visible = false;
               this.getView().bigLevel.sixTower.visible = false;
               this.getView().bigLevel.hunderTower.hunger1.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.hunderTower.hunger2.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.hunderTower.hunger3.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.hunderTower.hunger4.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.hunderTower.hunger5.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.hunderTower.hunger6.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.hunderTower.hunger1.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.hunderTower.hunger2.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.hunderTower.hunger3.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.hunderTower.hunger4.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.hunderTower.hunger5.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.hunderTower.hunger6.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.hunderTower.hunger1.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.hunderTower.hunger2.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.hunderTower.hunger3.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.hunderTower.hunger4.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.hunderTower.hunger5.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.hunderTower.hunger6.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.hunderTower.hunger3.filters = [FilterLib.glow_Ora];
               this.getView().bigLevel.hunderTower.hunger3.mouseEnabled = true;
               break;
            case 4:
               this.getView().bigLevel.redTower.visible = false;
               this.getView().bigLevel.monsterTower.visible = false;
               this.getView().bigLevel.hunderTower.visible = false;
               this.getView().bigLevel.fourTower.visible = true;
               this.getView().bigLevel.fiveTower.visible = false;
               this.getView().bigLevel.sixTower.visible = false;
               this.getView().bigLevel.fourTower.hot1.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.fourTower.hot2.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.fourTower.hot3.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.fourTower.hot4.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.fourTower.hot5.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.fourTower.hot6.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.fourTower.hot1.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.fourTower.hot2.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.fourTower.hot3.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.fourTower.hot4.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.fourTower.hot5.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.fourTower.hot6.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.fourTower.hot1.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.fourTower.hot2.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.fourTower.hot3.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.fourTower.hot4.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.fourTower.hot5.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.fourTower.hot6.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.fourTower.hot4.filters = [FilterLib.glow_Ora];
               this.getView().bigLevel.fourTower.hot4.mouseEnabled = true;
               break;
            case 5:
               this.getView().bigLevel.redTower.visible = false;
               this.getView().bigLevel.monsterTower.visible = false;
               this.getView().bigLevel.hunderTower.visible = false;
               this.getView().bigLevel.fourTower.visible = false;
               this.getView().bigLevel.fiveTower.visible = true;
               this.getView().bigLevel.sixTower.visible = false;
               this.getView().bigLevel.fiveTower.fiveTower5.filters = [FilterLib.glow_Ora];
               this.getView().bigLevel.fiveTower.fiveTower1.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.fiveTower.fiveTower2.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.fiveTower.fiveTower3.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.fiveTower.fiveTower4.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.fiveTower.fiveTower5.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.fiveTower.fiveTower6.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.fiveTower.fiveTower1.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.fiveTower.fiveTower2.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.fiveTower.fiveTower3.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.fiveTower.fiveTower4.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.fiveTower.fiveTower5.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.fiveTower.fiveTower6.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.fiveTower.fiveTower1.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.fiveTower.fiveTower2.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.fiveTower.fiveTower3.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.fiveTower.fiveTower4.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.fiveTower.fiveTower5.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.fiveTower.fiveTower6.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               break;
            case 6:
               this.getView().bigLevel.redTower.visible = false;
               this.getView().bigLevel.monsterTower.visible = false;
               this.getView().bigLevel.hunderTower.visible = false;
               this.getView().bigLevel.fourTower.visible = false;
               this.getView().bigLevel.fiveTower.visible = false;
               this.getView().bigLevel.sixTower.visible = true;
               this.getView().bigLevel.sixTower.sixTower6.filters = [FilterLib.glow_Ora];
               this.getView().bigLevel.sixTower.sixTower1.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.sixTower.sixTower2.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.sixTower.sixTower3.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.sixTower.sixTower4.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.sixTower.sixTower5.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.sixTower.sixTower6.addEventListener(MouseEvent.CLICK,this.onBigTowerClick);
               this.getView().bigLevel.sixTower.sixTower1.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.sixTower.sixTower2.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.sixTower.sixTower3.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.sixTower.sixTower4.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.sixTower.sixTower5.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.sixTower.sixTower6.addEventListener(MouseEvent.ROLL_OVER,this.onBigTowerOver);
               this.getView().bigLevel.sixTower.sixTower1.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.sixTower.sixTower2.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.sixTower.sixTower3.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.sixTower.sixTower4.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.sixTower.sixTower5.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
               this.getView().bigLevel.sixTower.sixTower6.addEventListener(MouseEvent.ROLL_OUT,this.onBigTowerOut);
         }
         _loc5_ = 0;
         while(_loc5_ < 3)
         {
            _loc8_ = new BigLevelUIOfTowerFight();
            _loc8_.x = 150;
            _loc8_.y = 180 + 77 * _loc5_;
            _loc8_.setInfo(_loc3_[_loc5_]);
            this.getView().addChild(_loc8_);
            _loc5_++;
         }
         this.bigTowerTip = new BigTowerTipOfTowerFight();
         this.bigTowerTip.visible = false;
         this.getView().addChild(this.bigTowerTip);
         var _loc6_:TowerData = param1 as TowerData;
         var _loc7_:RewardGetThingsInfo = _loc6_.rewardInfo();
         this.getView().shengyucishu.htmlText = StringUtil.substitute(Globalization.getString("towerfight.67"),_loc6_.freeRewardNum);
         this.getView().shengyucishuGold.htmlText = StringUtil.substitute(Globalization.getString("towerfight.68"),_loc6_.goldPrizeTime);
         MainData.getInstance().exitTipsData.impelCount = _loc6_.freeRewardNum;
         if(_loc6_.freeRewardNum + _loc6_.goldPrizeTime == 0)
         {
            this.getView().costGlod.visible = false;
         }
         else
         {
            this.getView().costGlod.htmlText = StringUtil.substitute(Globalization.getString("towerfight.2"),_loc6_.getRewardCostGold());
         }
         if(_loc7_.belly == 0 && _loc7_.exp == 0 && _loc7_.elementStone == 0 && _loc7_.energyStone == 0)
         {
            this.getView().getAward.setToolTip(Globalization.getString("towerfight.50"));
            this.flag = false;
         }
         else
         {
            this.flag = true;
            this.getView().getAwardTip.belly.text = String(_loc7_.belly);
            this.getView().getAwardTip.exp.text = String(_loc7_.exp);
            this.getView().getAwardTip.element.text = String(_loc7_.elementStone);
            this.getView().getAwardTip.energy.text = String(_loc7_.energyStone);
            this.getView().getAwardTip.demonKernel.text = String(_loc7_.demonKernel);
            if(_loc7_.items.length != 0)
            {
               _loc9_ = int(_loc7_.items.length);
               _loc5_ = 0;
               while(_loc5_ < _loc9_)
               {
                  _loc10_ = new Slot();
                  _loc10_.setItem(_loc7_.items[_loc5_],false,false,false,false);
                  this.getView().getAwardTip.goodList.addChild(_loc10_);
                  _loc5_++;
               }
            }
         }
      }
      
      private function onBigTowerClick(param1:MouseEvent) : void
      {
         switch(param1.currentTarget.name)
         {
            case "hot1":
            case "red1":
            case "hunger1":
            case "monster1":
            case "fiveTower1":
            case "sixTower1":
               sendNotification(TowerFightNotifications.CHACK_BIG_TOWER_FIGHT_LEVEL,1);
               break;
            case "hot2":
            case "red2":
            case "hunger2":
            case "monster2":
            case "fiveTower2":
            case "sixTower2":
               sendNotification(TowerFightNotifications.CHACK_BIG_TOWER_FIGHT_LEVEL,2);
               break;
            case "hot3":
            case "red3":
            case "hunger3":
            case "monster3":
            case "fiveTower3":
            case "sixTower3":
               sendNotification(TowerFightNotifications.CHACK_BIG_TOWER_FIGHT_LEVEL,3);
               break;
            case "hot4":
            case "red4":
            case "hunger4":
            case "monster4":
            case "fiveTower4":
            case "sixTower4":
               sendNotification(TowerFightNotifications.CHACK_BIG_TOWER_FIGHT_LEVEL,7);
               break;
            case "hot5":
            case "red5":
            case "hunger5":
            case "monster5":
            case "fiveTower5":
            case "sixTower5":
               sendNotification(TowerFightNotifications.CHACK_BIG_TOWER_FIGHT_LEVEL,9);
               break;
            case "hot6":
            case "red6":
            case "hunger6":
            case "monster6":
            case "fiveTower6":
            case "sixTower6":
               sendNotification(TowerFightNotifications.CHACK_BIG_TOWER_FIGHT_LEVEL,11);
         }
      }
      
      private function onBigTowerOver(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         switch(param1.currentTarget.name)
         {
            case "hot1":
            case "red1":
            case "hunger1":
            case "monster1":
            case "fiveTower1":
            case "sixTower1":
               _loc2_ = String(XmlManager.getXml("prison_big").elements()[0].@des);
               this.bigTowerTip.visible = true;
               this.bigTowerTip.txt.text = _loc2_;
               this.bigTowerTip.x = 240;
               this.bigTowerTip.y = 150;
               this.bigTowerTip.textBg.height = this.bigTowerTip.txt.height + 10;
               break;
            case "hot2":
            case "red2":
            case "hunger2":
            case "monster2":
            case "fiveTower2":
            case "sixTower2":
               _loc2_ = String(XmlManager.getXml("prison_big").elements()[1].@des);
               this.bigTowerTip.visible = true;
               this.bigTowerTip.txt.text = _loc2_;
               this.bigTowerTip.x = 240;
               this.bigTowerTip.y = 220;
               this.bigTowerTip.textBg.height = this.bigTowerTip.txt.height + 10;
               break;
            case "hot3":
            case "red3":
            case "hunger3":
            case "monster3":
            case "fiveTower3":
            case "sixTower3":
               _loc2_ = String(XmlManager.getXml("prison_big").elements()[2].@des);
               this.bigTowerTip.visible = true;
               this.bigTowerTip.txt.text = _loc2_;
               this.bigTowerTip.x = 240;
               this.bigTowerTip.y = 300;
               this.bigTowerTip.textBg.height = this.bigTowerTip.txt.height + 10;
               break;
            case "hot4":
            case "red4":
            case "hunger4":
            case "monster4":
            case "fiveTower4":
            case "sixTower4":
               _loc2_ = String(XmlManager.getXml("prison_big").elements()[6].@des);
               this.bigTowerTip.visible = true;
               this.bigTowerTip.txt.text = _loc2_;
               this.bigTowerTip.x = 240;
               this.bigTowerTip.y = 300;
               this.bigTowerTip.textBg.height = this.bigTowerTip.txt.height + 10;
               break;
            case "hot5":
            case "red5":
            case "hunger5":
            case "monster5":
            case "fiveTower5":
            case "sixTower5":
               _loc2_ = String(XmlManager.getXml("prison_big").elements()[8].@des);
               this.bigTowerTip.visible = true;
               this.bigTowerTip.txt.text = _loc2_;
               this.bigTowerTip.x = 240;
               this.bigTowerTip.y = 300;
               this.bigTowerTip.textBg.height = this.bigTowerTip.txt.height + 10;
               break;
            case "hot6":
            case "red6":
            case "hunger6":
            case "monster6":
            case "fiveTower6":
            case "sixTower6":
               _loc2_ = String(XmlManager.getXml("prison_big").elements()[10].@des);
               this.bigTowerTip.visible = true;
               this.bigTowerTip.txt.text = _loc2_;
               this.bigTowerTip.x = 240;
               this.bigTowerTip.y = 300;
               this.bigTowerTip.textBg.height = this.bigTowerTip.txt.height + 10;
         }
      }
      
      private function onBigTowerOut(param1:MouseEvent) : void
      {
         this.bigTowerTip.visible = false;
      }
      
      public function getView() : TowerFightStageUI
      {
         return this.viewComponent as TowerFightStageUI;
      }
   }
}

