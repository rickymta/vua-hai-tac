package servicechallengeworship.util
{
   import flash.text.TextFieldAutoSize;
   import game.data.MainData;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.BigPageNavigator;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class ChampPrizeItem extends UISprite
   {
      
      private static const SLOT_NUM_MAX:int = 4;
      
      private var _prizeBox:UIBox;
      
      private var _horPage:BigPageNavigator;
      
      private var _slotArr:Array = [];
      
      private var _prizeDataArr:Array = [];
      
      private var _prizeTypeLable:Label;
      
      public var lightBg:UISkin;
      
      public function ChampPrizeItem()
      {
         var _loc3_:PrizeContent = null;
         super();
         var _loc1_:UISkin = UIManager.getUISkin("stridePrizeBg");
         _loc1_.setSize(470,86);
         this.addChild(_loc1_);
         this.lightBg = UIManager.getUISkin("bg_hero_red");
         this.lightBg.setSize(470,86);
         this.lightBg.visible = false;
         this.addChild(this.lightBg);
         this._prizeTypeLable = new Label("",TextFormatLib.format_0xFFF600_14px);
         this._prizeTypeLable.x = -13;
         this._prizeTypeLable.y = 15;
         this._prizeTypeLable.autoSize = TextFieldAutoSize.CENTER;
         this._prizeTypeLable.width = 130;
         this.addChild(this._prizeTypeLable);
         this._prizeBox = new UIBox();
         this._prizeBox.x = 115;
         this._prizeBox.y = 3;
         this._prizeBox.lineMaxChildrenNumber = SLOT_NUM_MAX;
         this._prizeBox.rowMaxChildrenNumber = 1;
         this._prizeBox.rowSpace = 2;
         this.addChild(this._prizeBox);
         var _loc2_:int = 0;
         while(_loc2_ < SLOT_NUM_MAX)
         {
            _loc3_ = new PrizeContent();
            this._slotArr.push(_loc3_);
            _loc2_++;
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
         var _loc7_:PrizeContent = null;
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
               this._horPage = new BigPageNavigator(300,55,UIManager.getMultiUISkin("prizeLeftArrow"),UIManager.getMultiUISkin("prizeRightArrow"));
               this._horPage.x = 108;
               this._horPage.y = 15;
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
               _loc7_.prizeSlot.setStridePrizeData(param1,"reward_belly",_loc8_["reward_belly"],_loc4_ * _loc8_["reward_belly"]);
               _loc7_.prizeLabel.text = StringUtil.substitute(Globalization.getString("activity.96"),_loc8_["reward_belly"]);
            }
            else if(_loc8_.hasOwnProperty("reward_experience"))
            {
               _loc7_.prizeSlot.setStridePrizeData(param1,"reward_experience",_loc8_["reward_experience"],_loc4_ * _loc8_["reward_experience"]);
               _loc7_.prizeLabel.text = StringUtil.substitute(Globalization.getString("activity.97"),_loc8_["reward_experience"]);
            }
            else if(_loc8_.hasOwnProperty("reward_prestige"))
            {
               _loc7_.prizeSlot.setStridePrizeData(param1,"reward_prestige",_loc8_["reward_prestige"],_loc8_["reward_prestige"]);
               _loc7_.prizeLabel.text = StringUtil.substitute(Globalization.getString("sign.11"),_loc8_["reward_prestige"]);
            }
            else if(_loc8_.hasOwnProperty("reward_gold"))
            {
               _loc7_.prizeSlot.setStridePrizeData(param1,"reward_gold",_loc8_["reward_gold"],_loc8_["reward_gold"]);
               _loc7_.prizeLabel.text = StringUtil.substitute(Globalization.getString("Globalization.218"),_loc8_["reward_gold"]);
            }
            else if(_loc8_.hasOwnProperty("reward_execution"))
            {
               _loc7_.prizeSlot.setStridePrizeData(param1,"reward_execution",_loc8_["reward_execution"],_loc8_["reward_execution"]);
               _loc7_.prizeLabel.text = StringUtil.substitute(Globalization.getString("sign.8"),_loc8_["reward_execution"]);
            }
            else if(_loc8_.hasOwnProperty("reward_items"))
            {
               _loc9_ = _loc8_["reward_items"].split("|");
               _loc7_.prizeSlot.setStridePrizeData(param1,"reward_items",int(_loc9_[1]),int(_loc9_[0]));
               if(int(_loc9_[1]) > 1)
               {
                  _loc7_.prizeLabel.htmlText = StringUtil.substitute("{0}*{1}",MessageReceive.getItemColorName(int(_loc9_[0])),int(_loc9_[1]));
               }
               else
               {
                  _loc7_.prizeLabel.htmlText = MessageReceive.getItemColorName(int(_loc9_[0]));
               }
            }
            else if(_loc8_.hasOwnProperty("reward_honour"))
            {
               _loc7_.prizeSlot.setStridePrizeData(param1,"reward_honour",_loc8_["reward_honour"],_loc8_["reward_honour"]);
               _loc7_.prizeLabel.text = StringUtil.substitute(Globalization.getString("activity.65"),_loc8_["reward_honour"]);
            }
            this._prizeBox.addChild(_loc7_);
            _loc2_++;
         }
      }
      
      public function setPrize(param1:int, param2:int, param3:int, param4:int) : void
      {
         var prizeXml:XML;
         var getItemArr:Array = null;
         var len:int = 0;
         var i:int = 0;
         var itemInfoArr:Array = null;
         var prizeId:int = param1;
         var quality:int = param2;
         var topRank:int = param3;
         var bottomRank:int = param4;
         if(topRank == bottomRank)
         {
            this._prizeTypeLable.text = StringUtil.substitute(Globalization.getString("peeknessFight.22"),topRank.toString());
         }
         else
         {
            this._prizeTypeLable.text = StringUtil.substitute(Globalization.getString("peeknessFight.22"),topRank) + "-" + StringUtil.substitute(Globalization.getString("peeknessFight.22"),bottomRank);
         }
         prizeXml = XmlManager.getXml("leitai_jiangli").children().(@ID == prizeId)[0];
         if(!prizeXml)
         {
            return;
         }
         this._prizeDataArr.length = 0;
         if(int(prizeXml.@reward_belly) != 0)
         {
            this._prizeDataArr.push({"reward_belly":int(prizeXml.@reward_belly)});
         }
         if(int(prizeXml.@reward_experience) != 0)
         {
            this._prizeDataArr.push({"reward_experience":int(prizeXml.@reward_experience)});
         }
         if(int(prizeXml.@reward_gold) != 0)
         {
            this._prizeDataArr.push({"reward_gold":int(prizeXml.@reward_gold)});
         }
         if(int(prizeXml.@reward_prestige) != 0)
         {
            this._prizeDataArr.push({"reward_prestige":int(prizeXml.@reward_prestige)});
         }
         if(int(prizeXml.@reward_execution) != 0)
         {
            this._prizeDataArr.push({"reward_execution":int(prizeXml.@reward_execution)});
         }
         if(int(prizeXml.@reward_soul) != 0)
         {
            this._prizeDataArr.push({"reward_soul":int(prizeXml.@reward_soul)});
         }
         if(prizeXml.@reward_items != "")
         {
            getItemArr = prizeXml.@reward_items.split(",");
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
         if(int(prizeXml.@reward_honour) != 0)
         {
            this._prizeDataArr.push({"reward_honour":int(prizeXml.@reward_honour)});
         }
         this.updateSlot(quality);
      }
   }
}

import flash.display.Sprite;
import mmo.ext.font.TextFormatLib;
import mmo.ui.control.label.Label;
import mmo.ui.control.slot.PrizeSlot;
import util.createLabel;

class PrizeContent extends Sprite
{
   
   public var prizeSlot:PrizeSlot;
   
   public var prizeLabel:Label;
   
   public function PrizeContent()
   {
      super();
      this.prizeSlot = new PrizeSlot();
      this.prizeSlot.x = 13;
      this.addChild(this.prizeSlot);
      this.prizeLabel = createLabel("",1,48,75,this,"center",TextFormatLib.format_0xFFB932_12px_center,null,false,true);
   }
}
