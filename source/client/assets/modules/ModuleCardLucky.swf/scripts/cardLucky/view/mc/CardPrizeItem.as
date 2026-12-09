package cardLucky.view.mc
{
   import cardLucky.manager.CardLuckyManager;
   import flash.display.Sprite;
   import game.data.MainData;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.BigPageNavigator;
   import mmo.ui.control.slot.PrizeSlot;
   
   public class CardPrizeItem extends Sprite
   {
      
      private static const SLOT_NUM_MAX:int = 4;
      
      private var _prizeTitleLabel:Label;
      
      private var _prizeBox:UIBox;
      
      private var _horPage:BigPageNavigator;
      
      private var _slotArr:Array = [];
      
      private var _prizeDataArr:Array = [];
      
      private var _id:int;
      
      public function CardPrizeItem(param1:int)
      {
         super();
         this._id = param1 + 1;
         this.initUI(param1);
      }
      
      private function initUI(param1:int) : void
      {
         var _loc6_:PrizeSlot = null;
         var _loc2_:UISkin = UIManager.getUISkin("cardPrizeItemBg");
         this.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("prizeTitle" + param1);
         _loc3_.x = 20;
         _loc3_.y = 2;
         this.addChild(_loc3_);
         var _loc4_:String = CardLuckyManager.getPrizeDescByIndex(param1);
         this._prizeTitleLabel = new Label(_loc4_,TextFormatLib.format_0xffb932_12px);
         this._prizeTitleLabel.x = 20;
         this._prizeTitleLabel.y = 22;
         this._prizeTitleLabel.width = 64;
         this._prizeTitleLabel.wordWrap = true;
         this._prizeTitleLabel.autoSize = "center";
         this.addChild(this._prizeTitleLabel);
         this._prizeBox = new UIBox();
         this._prizeBox.x = 126;
         this._prizeBox.y = 6;
         this._prizeBox.lineMaxChildrenNumber = SLOT_NUM_MAX;
         this._prizeBox.rowMaxChildrenNumber = 1;
         this._prizeBox.rowSpace = 6;
         this.addChild(this._prizeBox);
         var _loc5_:int = 0;
         while(_loc5_ < SLOT_NUM_MAX)
         {
            _loc6_ = new PrizeSlot();
            this._slotArr.push(_loc6_);
            _loc5_++;
         }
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
         while(this._prizeBox.numChildren)
         {
            this._prizeBox.removeChildAt(0);
         }
         var _loc2_:int = 0;
         var _loc3_:int = int(this._prizeDataArr.length);
         if(this._prizeDataArr.length > SLOT_NUM_MAX)
         {
            if(!this._horPage)
            {
               this._horPage = new BigPageNavigator(232,55,UIManager.getMultiUISkin("arrow_left_small"),UIManager.getMultiUISkin("arrow_right_small"));
               this._horPage.x = 106;
               this._horPage.y = 1;
               this.addChild(this._horPage);
               this._horPage.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
               this._horPage.totalPage = Math.ceil(this._prizeDataArr.length / SLOT_NUM_MAX);
            }
            if(this._horPage)
            {
               this._horPage.visible = true;
            }
            _loc5_ = int(this._horPage.currentPage);
            _loc6_ = int(this._horPage.totalPage);
            _loc2_ = (_loc5_ - 1) * SLOT_NUM_MAX;
            _loc3_ = _loc5_ == _loc6_ ? int(this._prizeDataArr.length) : int(_loc5_ * SLOT_NUM_MAX);
         }
         else if(this._horPage)
         {
            this._horPage.visible = false;
         }
         var _loc4_:int = int(MainData.getInstance().groupData.roleModle.level);
         while(_loc2_ < _loc3_)
         {
            _loc7_ = this._slotArr[_loc2_ % SLOT_NUM_MAX];
            _loc8_ = this._prizeDataArr[_loc2_];
            if(_loc8_.hasOwnProperty("reward_belly"))
            {
               _loc7_.setStridePrizeData(param1,"reward_belly",_loc8_["reward_belly"],_loc4_ * _loc8_["reward_belly"]);
            }
            else if(_loc8_.hasOwnProperty("reward_experience"))
            {
               _loc7_.setStridePrizeData(param1,"reward_experience",_loc8_["reward_experience"],_loc4_ * _loc8_["reward_experience"]);
            }
            else if(_loc8_.hasOwnProperty("reward_prestige"))
            {
               _loc7_.setStridePrizeData(param1,"reward_prestige",_loc8_["reward_prestige"],_loc8_["reward_prestige"]);
            }
            else if(_loc8_.hasOwnProperty("reward_gold"))
            {
               _loc7_.setStridePrizeData(param1,"reward_gold",_loc8_["reward_gold"],_loc8_["reward_gold"]);
            }
            else if(_loc8_.hasOwnProperty("reward_execution"))
            {
               _loc7_.setStridePrizeData(param1,"reward_execution",_loc8_["reward_execution"],_loc8_["reward_execution"]);
            }
            else if(_loc8_.hasOwnProperty("reward_items"))
            {
               _loc9_ = _loc8_["reward_items"].split("|");
               _loc7_.setStridePrizeData(param1,"reward_items",int(_loc9_[1]),int(_loc9_[0]));
            }
            else if(_loc8_.hasOwnProperty("reward_element"))
            {
               _loc7_.setStridePrizeData(param1,"reward_element",_loc8_["reward_element"],_loc8_["reward_element"]);
            }
            else if(_loc8_.hasOwnProperty("reward_energy"))
            {
               _loc7_.setStridePrizeData(param1,"reward_energy",_loc8_["reward_energy"],_loc8_["reward_energy"]);
            }
            this._prizeBox.addChild(_loc7_);
            _loc2_++;
         }
      }
      
      public function setPrize(param1:int, param2:int) : void
      {
         var prizeXml:XML = null;
         var getItemArr:Array = null;
         var len:int = 0;
         var i:int = 0;
         var itemInfoArr:Array = null;
         var prizeId:int = param1;
         var quality:int = param2;
         prizeXml = XmlManager.getXml("cardguess_reward").children().(@id == prizeId)[0];
         if(!prizeXml)
         {
            return;
         }
         this._prizeDataArr.length = 0;
         if(int(prizeXml.@belly) != 0)
         {
            this._prizeDataArr.push({"reward_belly":int(prizeXml.@belly)});
         }
         if(int(prizeXml.@experience) != 0)
         {
            this._prizeDataArr.push({"reward_experience":int(prizeXml.@experience)});
         }
         if(int(prizeXml.@execution) != 0)
         {
            this._prizeDataArr.push({"reward_execution":int(prizeXml.@execution)});
         }
         if(int(prizeXml.@gold) != 0)
         {
            this._prizeDataArr.push({"reward_gold":int(prizeXml.@gold)});
         }
         if(int(prizeXml.@prestige) != 0)
         {
            this._prizeDataArr.push({"reward_prestige":int(prizeXml.@prestige)});
         }
         if(int(prizeXml.@element) != 0)
         {
            this._prizeDataArr.push({"reward_element":int(prizeXml.@element)});
         }
         if(int(prizeXml.@energy) != 0)
         {
            this._prizeDataArr.push({"reward_energy":int(prizeXml.@energy)});
         }
         if(prizeXml.@item != "")
         {
            getItemArr = prizeXml.@item.split(",");
            len = int(getItemArr.length);
            i = 0;
            while(i < len)
            {
               itemInfoArr = getItemArr[i].split("|");
               if(int(itemInfoArr[1]) != 0)
               {
                  this._prizeDataArr.push({"reward_items":getItemArr[i]});
               }
               i++;
            }
         }
         this.updateSlot(quality);
      }
      
      public function get id() : int
      {
         return this._id;
      }
   }
}

