package warena.MVC.view.component.win
{
   import flash.text.TextFieldAutoSize;
   import game.events.PageNavigatorEvent;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.UIManager;
   import game.modules.activity.view.mc.ActivityPrizeBaseUI;
   import game.modules.activity.view.mc.prize.*;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.BigPageNavigator;
   import mx.utils.StringUtil;
   import util.Globalization;
   import warena.model.PrizeInfoOfArena;
   
   public class ArenaPrizeListItem extends UISprite
   {
      
      private static const SLOT_NUM_MAX:int = 6;
      
      private var _prizeBox:UIBox;
      
      protected var _prizeTypeLable:Label;
      
      private var _horPage:BigPageNavigator;
      
      private var _slotArr:Array;
      
      protected var _prizeDataArr:Array;
      
      public function ArenaPrizeListItem()
      {
         var _loc3_:PrizeContent = null;
         super();
         this._slotArr = [];
         this._prizeDataArr = [];
         var _loc1_:UISkin = UIManager.getUISkin("worldTreePrizeBg");
         _loc1_.setSize(ActivityPrizeBaseUI.PRIZE_BG_WIDTH,ActivityPrizeBaseUI.PRIZE_BG_HEIGHT);
         this.addChild(_loc1_);
         this._prizeTypeLable = new Label("",TextFormatLib.format_0xFFF600_14px);
         this._prizeTypeLable.y = 30;
         this._prizeTypeLable.autoSize = TextFieldAutoSize.CENTER;
         this._prizeTypeLable.width = 130;
         this.addChild(this._prizeTypeLable);
         this._prizeBox = new UIBox();
         this._prizeBox.x = 148;
         this._prizeBox.y = 3;
         this._prizeBox.lineMaxChildrenNumber = SLOT_NUM_MAX;
         this._prizeBox.rowMaxChildrenNumber = 1;
         this._prizeBox.rowSpace = 3;
         this.addChild(this._prizeBox);
         var _loc2_:int = 0;
         while(_loc2_ < SLOT_NUM_MAX)
         {
            _loc3_ = new PrizeContent();
            this._slotArr.push(_loc3_);
            _loc2_++;
         }
      }
      
      protected function getItemColorName(param1:int) : String
      {
         var _loc2_:IBasicInterface = ItemManager.getInstance().getItemTemplate(param1.toString());
         var _loc3_:uint = uint(ItemQualityInfo.getQualityColor(_loc2_.quality));
         var _loc4_:String = "#" + _loc3_.toString(16);
         return "<font color=\'" + _loc4_ + "\'>" + _loc2_.name + "</font>";
      }
      
      protected function onPageChange(param1:PageNavigatorEvent) : void
      {
         this.updateSlot();
      }
      
      protected function updateSlot(param1:int = 6) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:PrizeContent = null;
         var _loc8_:Object = null;
         var _loc9_:Array = null;
         while(this._prizeBox.numChildren)
         {
            this._prizeBox.removeChildAt(0) as ActivityPrizeItem;
         }
         var _loc2_:int = 0;
         var _loc3_:int = int(this._prizeDataArr.length);
         if(this._prizeDataArr.length > SLOT_NUM_MAX)
         {
            if(!this._horPage)
            {
               this._horPage = new BigPageNavigator(435,55,UIManager.getMultiUISkin("prizeLeftArrow"),UIManager.getMultiUISkin("prizeRightArrow"));
               this._horPage.x = 135;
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
         var _loc4_:int = 1;
         while(_loc2_ < _loc3_)
         {
            _loc7_ = this._slotArr[_loc2_ % SLOT_NUM_MAX];
            _loc8_ = this._prizeDataArr[_loc2_];
            if(_loc8_.hasOwnProperty("reward_belly"))
            {
               _loc7_.prizeLabel.text = StringUtil.substitute(Globalization.getString("arena.62"),_loc8_["reward_belly"]);
               _loc7_.prizeSlot.setStridePrizeData(param1,"reward_belly",_loc8_["reward_belly"],_loc4_ * _loc8_["reward_belly"],_loc7_.prizeLabel.text);
            }
            else if(_loc8_.hasOwnProperty("reward_gold"))
            {
               _loc7_.prizeLabel.text = StringUtil.substitute(Globalization.getString("arena.63"),_loc8_["reward_gold"]);
               _loc7_.prizeSlot.setStridePrizeData(param1,"reward_gold",_loc8_["reward_gold"],_loc4_ * _loc8_["reward_gold"],_loc7_.prizeLabel.text);
            }
            else if(_loc8_.hasOwnProperty("reward_experience"))
            {
               _loc7_.prizeLabel.text = StringUtil.substitute(Globalization.getString("arena.64"),_loc8_["reward_experience"]);
               _loc7_.prizeSlot.setStridePrizeData(param1,"reward_experience",_loc8_["reward_experience"],_loc4_ * _loc8_["reward_experience"],_loc7_.prizeLabel.text);
            }
            else if(_loc8_.hasOwnProperty("reward_prestige"))
            {
               _loc7_.prizeLabel.text = StringUtil.substitute(Globalization.getString("sign.11"),_loc8_["reward_prestige"]);
               _loc7_.prizeSlot.setStridePrizeData(param1,"reward_prestige",_loc8_["reward_prestige"],_loc8_["reward_prestige"],_loc7_.prizeLabel.text);
            }
            else if(_loc8_.hasOwnProperty("reward_element"))
            {
               _loc7_.prizeLabel.text = StringUtil.substitute(Globalization.getString("sign.26"),_loc8_["reward_element"]);
               _loc7_.prizeSlot.setStridePrizeData(param1,"reward_element",_loc8_["reward_element"],_loc8_["reward_element"],_loc7_.prizeLabel.text);
            }
            else if(_loc8_.hasOwnProperty("reward_energy"))
            {
               _loc7_.prizeLabel.text = StringUtil.substitute(Globalization.getString("sign.27"),_loc8_["reward_energy"]);
               _loc7_.prizeSlot.setStridePrizeData(param1,"reward_energy",_loc8_["reward_energy"],_loc8_["reward_energy"],_loc7_.prizeLabel.text);
            }
            else if(_loc8_.hasOwnProperty("reward_tech"))
            {
               _loc7_.prizeLabel.text = StringUtil.substitute(Globalization.getString("sign.30"),_loc8_["reward_tech"]);
               _loc7_.prizeSlot.setStridePrizeData(param1,"reward_tech",_loc8_["reward_tech"],_loc8_["reward_tech"],_loc7_.prizeLabel.text);
            }
            else if(_loc8_.hasOwnProperty("reward_strongWorldPoint"))
            {
               _loc7_.prizeLabel.text = StringUtil.substitute(Globalization.getString("StrongWorldFight.11"),_loc8_["reward_strongWorldPoint"]);
               _loc7_.prizeSlot.setStridePrizeData(param1,"reward_strongWorldPoint",_loc8_["reward_strongWorldPoint"],_loc8_["reward_strongWorldPoint"],_loc7_.prizeLabel.text);
            }
            else if(_loc8_.hasOwnProperty("reward_items"))
            {
               _loc9_ = _loc8_["reward_items"].split("|");
               _loc7_.prizeSlot.setStridePrizeData(param1,"reward_items",int(_loc9_[1]),int(_loc9_[0]));
               if(int(_loc9_[1]) > 1)
               {
                  _loc7_.prizeLabel.htmlText = StringUtil.substitute("{0}*{1}",this.getItemColorName(int(_loc9_[0])),int(_loc9_[1]));
               }
               else
               {
                  _loc7_.prizeLabel.htmlText = this.getItemColorName(int(_loc9_[0]));
               }
            }
            this._prizeBox.addChild(_loc7_);
            _loc2_++;
         }
      }
      
      public function setPrize(param1:PrizeInfoOfArena, param2:int = 6) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Array = null;
         if(!param1)
         {
            return;
         }
         this._prizeDataArr.length = 0;
         this._prizeTypeLable.text = StringUtil.substitute(Globalization.getString("activity.81"),param1.positon);
         if(param1.beili != 0)
         {
            this._prizeDataArr.push({"reward_belly":param1.beili});
         }
         if(param1.yueli != 0)
         {
            this._prizeDataArr.push({"reward_experience":param1.yueli});
         }
         if(param1.weiwang != 0)
         {
            this._prizeDataArr.push({"reward_prestige":param1.weiwang});
         }
         if(param1.gold != 0)
         {
            this._prizeDataArr.push({"reward_gold":param1.gold});
         }
         if(param1.prizeItem != null && param1.prizeItem.length != 0)
         {
            _loc3_ = param1.prizeItem;
            _loc4_ = int(_loc3_.length);
            _loc5_ = 0;
            while(_loc5_ < _loc4_)
            {
               _loc6_ = _loc3_[_loc5_].split("|");
               if(int(_loc6_[1]) != 0)
               {
                  this._prizeDataArr.push({"reward_items":_loc3_[_loc5_]});
               }
               _loc5_++;
            }
         }
         this.updateSlot(param2);
      }
   }
}

import flash.display.Sprite;
import mmo.ext.font.TextFormatLib;
import mmo.ui.control.label.Label;
import util.createLabel;
import warena.MVC.view.component.prize.ArenaPrizeSlot;

class PrizeContent extends Sprite
{
   
   public var prizeSlot:ArenaPrizeSlot;
   
   public var prizeLabel:Label;
   
   public function PrizeContent()
   {
      super();
      this.prizeSlot = new ArenaPrizeSlot();
      this.prizeSlot.x = 11;
      this.addChild(this.prizeSlot);
      this.prizeLabel = createLabel("",1,48,70,this,"center",TextFormatLib.format_0xFFB932_12px_center,null,false,true);
   }
}
