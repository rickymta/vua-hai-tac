package cruise.view.mc
{
   import cruise.manager.CruiseIslandData;
   import cruise.manager.CruiseManager;
   import flash.display.Sprite;
   import flash.geom.Point;
   import game.data.MainData;
   import game.events.PageNavigatorEvent;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.BigPageNavigator;
   import mmo.ui.control.slot.PrizeSlot;
   
   public class CruiseTipsInfo extends Sprite
   {
      
      private static const SLOT_NUM_MAX:int = 3;
      
      private var _icon:Icon;
      
      private var _nameLabel:Label;
      
      private var _descLabel:Label;
      
      private var _rewardBox:UIBox;
      
      private var _horPage:BigPageNavigator;
      
      private var _slotArr:Array = [];
      
      private var _rewardDataArr:Array = [];
      
      public function CruiseTipsInfo()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc5_:PrizeSlot = null;
         var _loc1_:UISkin = UIManager.getUISkin("info_bg");
         _loc1_.setSize(180,210);
         this.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("formation_bg");
         _loc2_.x = 8;
         _loc2_.y = 8;
         this.addChild(_loc2_);
         this._icon = new Icon();
         this._icon.x = 8;
         this._icon.y = 8;
         this.addChild(this._icon);
         this._nameLabel = new Label("",TextFormatLib.format_0xFFB932_14px_center);
         this._nameLabel.x = 64;
         this._nameLabel.y = 24;
         this.addChild(this._nameLabel);
         var _loc3_:UISkin = UIManager.getUISkin("line2");
         _loc3_.width = 170;
         _loc3_.x = 2;
         _loc3_.y = 65;
         this.addChild(_loc3_);
         this._descLabel = new Label("",TextFormatLib.format_0xFFB932_12px);
         this._descLabel.x = 10;
         this._descLabel.y = 78;
         this._descLabel.width = 165;
         this._descLabel.wordWrap = true;
         this.addChild(this._descLabel);
         this._rewardBox = new UIBox();
         this._rewardBox.x = 10;
         this._rewardBox.y = 134;
         this._rewardBox.lineMaxChildrenNumber = SLOT_NUM_MAX;
         this._rewardBox.rowMaxChildrenNumber = 1;
         this._rewardBox.rowSpace = 3;
         this.addChild(this._rewardBox);
         var _loc4_:int = 0;
         while(_loc4_ < SLOT_NUM_MAX)
         {
            _loc5_ = new PrizeSlot();
            this._slotArr.push(_loc5_);
            _loc4_++;
         }
      }
      
      private function getItemColorName(param1:int) : String
      {
         var _loc2_:IBasicInterface = ItemManager.getInstance().getItemTemplate(param1.toString());
         var _loc3_:uint = uint(ItemQualityInfo.getQualityColor(_loc2_.quality));
         var _loc4_:String = "#" + _loc3_.toString(16);
         return "<font color=\'" + _loc4_ + "\'>" + _loc2_.name + "</font>";
      }
      
      private function onPageChange(param1:PageNavigatorEvent) : void
      {
         this.updateSlot();
      }
      
      private function updateSlot(param1:int = 6) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:PrizeSlot = null;
         var _loc8_:Object = null;
         var _loc9_:Array = null;
         while(this._rewardBox.numChildren)
         {
            this._rewardBox.removeChildAt(0);
         }
         var _loc2_:int = 0;
         var _loc3_:int = int(this._rewardDataArr.length);
         if(this._rewardDataArr.length > SLOT_NUM_MAX)
         {
            if(!this._horPage)
            {
               this._horPage = new BigPageNavigator(166,55,UIManager.getMultiUISkin("prizeLeftArrow"),UIManager.getMultiUISkin("prizeRightArrow"));
               this._horPage.y = 140;
               this.addChild(this._horPage);
               this._horPage.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
               this._horPage.totalPage = Math.ceil(this._rewardDataArr.length / SLOT_NUM_MAX);
            }
            if(this._horPage)
            {
               this._horPage.visible = true;
            }
            _loc5_ = int(this._horPage.currentPage);
            _loc6_ = int(this._horPage.totalPage);
            _loc2_ = (_loc5_ - 1) * SLOT_NUM_MAX;
            _loc3_ = _loc5_ == _loc6_ ? int(this._rewardDataArr.length) : int(_loc5_ * SLOT_NUM_MAX);
         }
         else if(this._horPage)
         {
            this._horPage.visible = false;
         }
         var _loc4_:int = int(MainData.getInstance().groupData.roleModle.level);
         while(_loc2_ < _loc3_)
         {
            _loc7_ = this._slotArr[_loc2_ % SLOT_NUM_MAX];
            _loc8_ = this._rewardDataArr[_loc2_];
            if(_loc8_.hasOwnProperty("reward_belly"))
            {
               _loc7_.setStridePrizeData(param1,"reward_belly",_loc8_["reward_belly"],_loc8_["reward_belly"] * _loc4_);
            }
            else if(_loc8_.hasOwnProperty("reward_belly_single"))
            {
               _loc7_.setStridePrizeData(param1,"reward_belly_single",_loc8_["reward_belly_single"],_loc8_["reward_belly_single"]);
            }
            else if(_loc8_.hasOwnProperty("reward_experience"))
            {
               _loc7_.setStridePrizeData(param1,"reward_experience",_loc8_["reward_experience"],_loc8_["reward_experience"] * _loc4_);
            }
            else if(_loc8_.hasOwnProperty("reward_experience_single"))
            {
               _loc7_.setStridePrizeData(param1,"reward_experience_single",_loc8_["reward_experience_single"],_loc8_["reward_experience_single"]);
            }
            else if(_loc8_.hasOwnProperty("reward_prestige"))
            {
               _loc7_.setStridePrizeData(param1,"reward_prestige",_loc8_["reward_prestige"],_loc8_["reward_prestige"]);
            }
            else if(_loc8_.hasOwnProperty("reward_element"))
            {
               _loc7_.setStridePrizeData(param1,"reward_element",_loc8_["reward_element"],_loc8_["reward_element"]);
            }
            else if(_loc8_.hasOwnProperty("reward_energy"))
            {
               _loc7_.setStridePrizeData(param1,"reward_energy",_loc8_["reward_energy"],_loc8_["reward_energy"]);
            }
            else if(_loc8_.hasOwnProperty("reward_items"))
            {
               _loc9_ = _loc8_["reward_items"].split("#");
               _loc7_.setStridePrizeData(param1,"reward_items",int(_loc9_[1]),int(_loc9_[0]));
            }
            else if(_loc8_.hasOwnProperty("reward_gold"))
            {
               _loc7_.setStridePrizeData(param1,"reward_gold",_loc8_["reward_gold"],_loc8_["reward_gold"]);
            }
            else if(_loc8_.hasOwnProperty("reward_recover"))
            {
               _loc7_.setStridePrizeData(param1,"reward_recover",_loc8_["reward_recover"],_loc8_["reward_recover"]);
            }
            else if(_loc8_.hasOwnProperty("reward_sign"))
            {
               _loc7_.setStridePrizeData(param1,"reward_sign",_loc8_["reward_sign"],_loc8_["reward_sign"]);
            }
            else if(_loc8_.hasOwnProperty("reward_execution"))
            {
               _loc7_.setStridePrizeData(param1,"reward_execution",_loc8_["reward_execution"],_loc8_["reward_execution"]);
            }
            this._rewardBox.addChild(_loc7_);
            _loc2_++;
         }
      }
      
      public function show(param1:CruiseIslandData, param2:Point) : void
      {
         var _loc3_:Array = null;
         var _loc4_:String = null;
         var _loc5_:Array = null;
         var _loc6_:String = null;
         var _loc7_:Number = NaN;
         var _loc8_:Object = null;
         var _loc9_:Array = null;
         var _loc10_:String = null;
         var _loc11_:Array = null;
         this._icon.setData(UrlManager.getCruiseUrl("islandSmall" + param1.islandUrl));
         this._nameLabel.htmlText = param1.islandName;
         this._descLabel.htmlText = param1.islandDesc;
         this._rewardDataArr.length = 0;
         if(param1.islandReward != "")
         {
            _loc3_ = param1.islandReward.split(",");
            for each(_loc4_ in _loc3_)
            {
               _loc5_ = _loc4_.split("|");
               _loc6_ = CruiseManager.getRewardNameById(int(_loc5_[0]));
               if(int(_loc5_[0]) == 5 || int(_loc5_[0]) == 20)
               {
                  _loc9_ = String(_loc5_[1]).split("@");
                  for each(_loc10_ in _loc9_)
                  {
                     _loc11_ = _loc10_.split("#");
                     if(int(_loc11_[1]) != 0)
                     {
                        _loc8_ = {};
                        _loc8_[_loc6_] = _loc10_;
                        this._rewardDataArr.push(_loc8_);
                     }
                  }
               }
               else
               {
                  _loc7_ = Number(_loc5_[1]);
                  _loc8_ = {};
                  _loc8_[_loc6_] = _loc7_;
                  this._rewardDataArr.push(_loc8_);
               }
            }
            this.updateSlot(5);
         }
         else
         {
            while(this._rewardBox.numChildren)
            {
               this._rewardBox.removeChildAt(0);
            }
         }
         this.x = param2.x;
         this.y = param2.y;
         if(param2.y + this.height > Core.stgH)
         {
            this.y = param2.y - this.height + 53;
         }
         if(param2.x + this.width > Core.stgW)
         {
            this.x = param2.x - this.width - 126;
         }
         this.x < 0 && (this.x = 0);
         this.y < 0 && (this.y = 0);
         Core.topView.addChild(this);
      }
   }
}

