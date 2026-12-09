package mediator
{
   import game.manager.UIManager;
   import gameData.BigLevelData;
   import gameData.SmallLevelData;
   import gameData.SmallLevelGetThingsData;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import view.TowerDecsWin;
   
   public class SmallTowerMediator extends Mediator
   {
      
      public static const NAME:String = "SmallTowerMediator";
      
      public function SmallTowerMediator(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [TowerFightNotifications.INI_TOWER_LEVEL_ARMY_LIST_INFO_COMPONENT,TowerFightNotifications.REFRESH_TOWER_LEVEL_ARMY_LIST_INFO_COMPONENT,TowerFightNotifications.INI_TOWER_LEVEL_GET_REWARD_COMPONENT,TowerFightNotifications.REFRESH_TOWER_LEVEL_GET_REWARD_COMPONENT,TowerFightNotifications.TOWER_FIGHT_ADD_ARROW_TO,TowerFightNotifications.TOWER_FIGHT_REMOVE_ARROW,TowerFightNotifications.TOWER_FIGHT_BIG_LEVEL_GIFT_BOX_STATE_REFERSH];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc3_:BigLevelData = null;
         _loc2_ = param1.getBody();
         switch(param1.getName())
         {
            case TowerFightNotifications.INI_TOWER_LEVEL_ARMY_LIST_INFO_COMPONENT:
               this.getView().addArms(_loc2_.data);
               break;
            case TowerFightNotifications.REFRESH_TOWER_LEVEL_ARMY_LIST_INFO_COMPONENT:
               this.getView().updateArms(_loc2_);
               break;
            case TowerFightNotifications.INI_TOWER_LEVEL_GET_REWARD_COMPONENT:
            case TowerFightNotifications.REFRESH_TOWER_LEVEL_GET_REWARD_COMPONENT:
               break;
            case TowerFightNotifications.TOWER_FIGHT_ADD_ARROW_TO:
               this.addArrow(_loc2_);
               break;
            case TowerFightNotifications.TOWER_FIGHT_REMOVE_ARROW:
               this.delArrow(_loc2_);
               break;
            case TowerFightNotifications.TOWER_FIGHT_BIG_LEVEL_GIFT_BOX_STATE_REFERSH:
               _loc3_ = _loc2_ as BigLevelData;
               this.updateBox(_loc3_);
         }
      }
      
      public function updateBox(param1:Object) : void
      {
         var _loc8_:UISkin = null;
         var _loc9_:int = 0;
         var _loc2_:BigLevelData = param1 as BigLevelData;
         var _loc3_:int = int(_loc2_.hasGiftTotalNum);
         var _loc4_:int = int(_loc2_.currentGiftNum);
         var _loc5_:int = this.getView().index;
         var _loc6_:int = _loc4_ - this.getView().index >= 10 ? 10 : int(_loc4_ - this.getView().index);
         if(_loc4_ == 0)
         {
            this.getView().prizeBox.pro_green.visible = false;
         }
         else
         {
            this.getView().prizeBox.pro_green.visible = true;
            if(_loc6_ >= 10)
            {
               this.getView().prizeBox.pro_green.height = 405;
            }
            else
            {
               this.getView().prizeBox.pro_green.height = (_loc6_ - 1) * 45;
            }
         }
         var _loc7_:int = 0;
         while(_loc7_ < _loc6_)
         {
            _loc8_ = UIManager.getUISkin("tower_green_bg");
            _loc8_.x = 40;
            _loc8_.y = 10 + 43.4 * _loc7_;
            this.getView().prizeBox.addChild(_loc8_);
            _loc7_++;
         }
         switch(_loc3_)
         {
            case 3:
               if(_loc2_.smallLevelModelList.length > 10)
               {
                  _loc9_ = 0;
                  while(_loc9_ < _loc3_)
                  {
                     this.getView().textNum = new Label("",TextFormatLib.format_0xfff25e_12px_s,[FilterLib.glow_0x272727]);
                     this.getView().textNum.x = 41;
                     this.getView().textNum.y = 10 + 43.4 * _loc9_;
                     this.getView().setNumTxt(_loc9_);
                     this.getView().prizeBox.addChild(this.getView().textNum);
                     _loc9_++;
                  }
               }
               else
               {
                  this.getView().setTxt(3);
               }
               break;
            case 4:
               if(_loc2_.smallLevelModelList.length <= 10)
               {
                  this.getView().setTxt(4);
                  break;
               }
            case 6:
            case 7:
            case 8:
            case 9:
            case 10:
               _loc9_ = 0;
               while(_loc9_ < _loc3_)
               {
                  this.getView().textNum = new Label("",TextFormatLib.format_0xfff25e_12px_s,[FilterLib.glow_0x272727]);
                  this.getView().textNum.x = 41;
                  this.getView().textNum.y = 10 + 43.4 * _loc9_;
                  this.getView().setNumTxt(_loc9_);
                  this.getView().prizeBox.addChild(this.getView().textNum);
                  _loc9_++;
               }
               break;
            default:
               _loc9_ = 0;
               while(_loc9_ < 10)
               {
                  this.getView().textNum = new Label("",TextFormatLib.format_0xfff25e_12px_s,[FilterLib.glow_0x272727]);
                  this.getView().textNum.x = 41;
                  this.getView().textNum.y = 10 + 43.4 * _loc9_;
                  this.getView().setNumTxt(_loc5_);
                  _loc5_++;
                  this.getView().prizeBox.addChild(this.getView().textNum);
                  _loc9_++;
               }
         }
      }
      
      public function setAwardWin(param1:Object) : void
      {
         var _loc2_:SmallLevelData = param1 as SmallLevelData;
         this.getView().awardWin.beili.text = String(_loc2_.canGetBelly);
         this.getView().awardWin.yueli.text = String(_loc2_.canGetExperience);
         this.getView().awardWin.yuansu.text = String(_loc2_.rewardElementStone);
         this.getView().awardWin.haihun.text = String(_loc2_.rewardEnergyStone);
      }
      
      public function addArrow(param1:Object) : void
      {
         var _loc4_:Number = NaN;
         var _loc2_:SmallLevelData = param1 as SmallLevelData;
         var _loc3_:int = _loc2_.levelIndex - 1;
         this.getView().currentArr[_loc3_].personNpc.filters = [];
         if(_loc3_ % 2 == 0)
         {
            this.getView().topEffect.x = 313;
         }
         else
         {
            this.getView().topEffect.x = 73;
         }
         this.getView().topEffect.y = 45 + 90 * int(_loc3_);
         this.getView().topEffect.visible = true;
         this.getView().topEffect.mouseEnabled = false;
         this.getView().topEffect.mouseChildren = false;
         if(Boolean(this.getView().topEffect) && Boolean(this.getView().topEffect.parent))
         {
            this.getView().topEffect.parent.removeChild(this.getView().topEffect);
         }
         this.getView().topEffect.gotoAndPlay(2);
         this.getView().sp.addChild(this.getView().topEffect);
         if(_loc3_ < 4)
         {
            this.getView().scro.nowUpdateUI();
            this.getView().scro.scrollTo(0);
         }
         else if(this.getView().smallIndex - _loc3_ < 5)
         {
            this.getView().scro.nowUpdateUI();
            this.getView().scro.scrollTo(1);
         }
         else if(_loc3_ > 50)
         {
            _loc4_ = (_loc3_ + 9) / (this.getView().smallIndex + 8);
            this.getView().scro.nowUpdateUI();
            this.getView().scro.scrollTo(_loc4_);
         }
         else if(_loc3_ > 30)
         {
            _loc4_ = (_loc3_ + 5) / (this.getView().smallIndex + 5);
            this.getView().scro.nowUpdateUI();
            this.getView().scro.scrollTo(_loc4_);
         }
         else if(_loc3_ > 20 && _loc3_ < 30)
         {
            _loc4_ = (_loc3_ + 3) / (this.getView().smallIndex + 3);
            this.getView().scro.nowUpdateUI();
            this.getView().scro.scrollTo(_loc4_);
         }
         else
         {
            _loc4_ = _loc3_ / this.getView().smallIndex;
            this.getView().scro.nowUpdateUI();
            this.getView().scro.scrollTo(_loc4_);
         }
      }
      
      public function delArrow(param1:Object) : void
      {
         this.getView().topEffect.visible = false;
      }
      
      public function iniRewardUI(param1:SmallLevelGetThingsData) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Slot = null;
         if(param1)
         {
            this.getView().gainGoods.beili.text = String(param1.belly);
            this.getView().gainGoods.yueli.text = String(param1.exp);
            this.getView().gainGoods.yuansu.text = String(param1.rewardElementStone);
            this.getView().gainGoods.haihun.text = String(param1.rewardEnergyStone);
            this.getView().gainGoods.slotList.clearAllChild(this.getView().gainGoods.slotList);
            if(param1.items)
            {
               _loc2_ = 0;
               while(_loc2_ < param1.items.length)
               {
                  _loc3_ = new Slot();
                  _loc3_.setItem(param1.items[_loc2_],false,false,false,false);
                  this.getView().gainGoods.slotList.addChild(_loc3_);
                  _loc2_++;
               }
            }
         }
      }
      
      public function updateData(param1:Object) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Slot = null;
         var _loc2_:SmallLevelGetThingsData = param1 as SmallLevelGetThingsData;
         if(_loc2_)
         {
            this.getView().gainGoods.beili.text = String(_loc2_.belly + uint(this.getView().gainGoods.beili.text));
            this.getView().gainGoods.yueli.text = String(_loc2_.exp + uint(this.getView().gainGoods.yueli.text));
            this.getView().gainGoods.yuansu.text = String(_loc2_.rewardElementStone + uint(this.getView().gainGoods.yuansu.text));
            this.getView().gainGoods.haihun.text = String(_loc2_.rewardEnergyStone + uint(this.getView().gainGoods.haihun.text));
            if(_loc2_.items)
            {
               _loc3_ = 0;
               while(_loc3_ < _loc2_.items.length)
               {
                  _loc4_ = new Slot();
                  _loc4_.setItem(_loc2_.items[_loc3_],false,false,false,false);
                  this.getView().gainGoods.slotList.addChild(_loc4_);
                  _loc3_++;
               }
            }
         }
      }
      
      public function getView() : TowerDecsWin
      {
         return this.viewComponent as TowerDecsWin;
      }
   }
}

