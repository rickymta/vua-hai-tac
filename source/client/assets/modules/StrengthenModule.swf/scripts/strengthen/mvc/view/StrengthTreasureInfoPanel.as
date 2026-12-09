package strengthen.mvc.view
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import game.items.framework.items.TreasureItem;
   import game.items.framework.templates.Template_Treasure;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.ProgressBar;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mx.utils.StringUtil;
   import strengthen.mvc.view.mc.TreasurePropertyStrengthMC;
   import util.Globalization;
   
   public class StrengthTreasureInfoPanel extends UISprite
   {
      
      private static const PROPERTY_MAX_NUM:int = 7;
      
      public static const TREASURE_STRENGTH:String = "Treasure_Strength_Handler";
      
      public static const TREASURE_STRENGTH_MORE:String = "Treasure_Strength_More_Handler";
      
      private var _proBar:ProgressBar;
      
      private var _rate_txt:Label;
      
      private var _itemName:Label;
      
      private var _forgeLv:Label;
      
      private var _itemIcon:Slot;
      
      private var _costNumMoreLabel:Label;
      
      private var _propertyArr:Array = [];
      
      private var _introMaxLabel:Label;
      
      private var _costMc1:CostComponent;
      
      private var _costMc2:CostComponent;
      
      private var _costMc3:CostComponent;
      
      private var _strengthBtn:Button;
      
      private var _strengthMoreBtn:Button;
      
      public function StrengthTreasureInfoPanel()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc6_:String = null;
         var _loc7_:TreasurePropertyStrengthMC = null;
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(206,416);
         addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("Strengthen.99"),TextFormatLib.format_0xebce82_12px);
         _loc2_.autoSize = TextFieldAutoSize.CENTER;
         _loc2_.x = 12;
         _loc2_.y = 2;
         _loc2_.width = 180;
         addChild(_loc2_);
         var _loc3_:Label = new Label("",TextFormatLib.format_0xFFED89_12px_center);
         _loc3_.x = 15;
         _loc3_.y = 28;
         _loc3_.wordWrap = true;
         var _loc4_:TextFormat = _loc3_.defaultTextFormat;
         _loc4_.leading = 3;
         _loc3_.defaultTextFormat = _loc4_;
         _loc3_.width = 175;
         addChild(_loc3_);
         _loc3_.text = Globalization.getString("Strengthen.90");
         this._itemName = new Label("",TextFormatLib.format_0xFFB932_12px);
         this._itemName.autoSize = TextFieldAutoSize.RIGHT;
         this._itemName.x = 30;
         this._itemName.y = 68;
         this._itemName.width = 100;
         addChild(this._itemName);
         this._forgeLv = new Label("",TextFormatLib.format_0x00FF00_12px);
         this._forgeLv.x = 136;
         this._forgeLv.y = 68;
         addChild(this._forgeLv);
         this._itemIcon = new Slot();
         this._itemIcon.x = 80;
         this._itemIcon.y = 90;
         addChild(this._itemIcon);
         var _loc5_:int = 0;
         while(_loc5_ < PROPERTY_MAX_NUM)
         {
            _loc6_ = "";
            switch(_loc5_)
            {
               case 0:
                  _loc6_ = Globalization.getString("Strengthen.36");
                  break;
               case 1:
                  _loc6_ = Globalization.getString("Strengthen.37");
                  break;
               case 2:
                  _loc6_ = Globalization.getString("Strengthen.40");
                  break;
               case 3:
                  _loc6_ = Globalization.getString("Strengthen.38");
                  break;
               case 4:
                  _loc6_ = Globalization.getString("Strengthen.41");
                  break;
               case 5:
                  _loc6_ = Globalization.getString("Strengthen.39");
                  break;
               case 6:
                  _loc6_ = Globalization.getString("Strengthen.42");
            }
            _loc7_ = new TreasurePropertyStrengthMC(_loc6_);
            _loc7_.y = 146 + _loc5_ * 19;
            this._propertyArr.push(_loc7_);
            this.addChild(_loc7_);
            _loc5_++;
         }
         this._introMaxLabel = new Label("",TextFormatLib.format_verdana_0xffed89_12px);
         this._introMaxLabel.x = 20;
         this._introMaxLabel.y = 282;
         addChild(this._introMaxLabel);
         this._costMc1 = new CostComponent(Globalization.getString("Strengthen.100"),"elementStone");
         this._costMc1.x = 25;
         this._costMc1.y = 305;
         addChild(this._costMc1);
         this._costMc2 = new CostComponent(Globalization.getString("Strengthen.101"));
         this._costMc2.x = 25;
         this._costMc2.y = 327;
         addChild(this._costMc2);
         this._costMc3 = new CostComponent(Globalization.getString("Strengthen.100"));
         this._costMc3.x = 25;
         this._costMc3.y = 349;
         addChild(this._costMc3);
         this._strengthBtn = new Button(Globalization.getString("Strengthen.60"),TextFormatLib.format_0xFFB932_12px,70,UIManager.getMultiUISkin("button_big"));
         this._strengthBtn.setTextOffset(0,-1);
         this._strengthBtn.x = 25;
         this._strengthBtn.y = 377;
         addChild(this._strengthBtn);
         this._strengthBtn.addEventListener(MouseEvent.CLICK,this.onClick);
         this._strengthMoreBtn = new Button(StringUtil.substitute(Globalization.getString("Strengthen.89"),10),null,70,UIManager.getMultiUISkin("button_big"));
         this._strengthMoreBtn.setTextOffset(0,-1);
         this._strengthMoreBtn.x = 110;
         this._strengthMoreBtn.y = 377;
         addChild(this._strengthMoreBtn);
         this._strengthMoreBtn.addEventListener(MouseEvent.CLICK,this.onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(param1.target == this._strengthBtn)
         {
            this.dispatchEvent(new Event(StrengthTreasureInfoPanel.TREASURE_STRENGTH));
         }
         else if(param1.target == this._strengthMoreBtn)
         {
            this.dispatchEvent(new Event(StrengthTreasureInfoPanel.TREASURE_STRENGTH_MORE));
         }
      }
      
      public function setTreasureStrengthData(param1:TreasureItem) : void
      {
         var _loc5_:TreasurePropertyStrengthMC = null;
         var _loc8_:Array = null;
         var _loc9_:int = 0;
         var _loc12_:String = null;
         if(param1 == null)
         {
            return;
         }
         this._strengthMoreBtn.filters = [];
         this._strengthMoreBtn.mouseEnabled = true;
         this._strengthBtn.filters = [];
         this._strengthBtn.mouseEnabled = true;
         this._itemName.text = param1.name;
         this._forgeLv.text = "+" + param1.reinforce_level;
         var _loc2_:SlotItem = new SlotItem();
         _loc2_.item = param1;
         this._itemIcon.setItem(_loc2_,false,false,false,false);
         var _loc3_:int = param1.strengthLevelMax - param1.reinforce_level >= 10 ? 10 : int(param1.strengthLevelMax - param1.reinforce_level);
         this._strengthMoreBtn.text = _loc3_ > 0 ? StringUtil.substitute(Globalization.getString("Strengthen.89"),_loc3_) : Globalization.getString("Strengthen.93");
         this._introMaxLabel.htmlText = StringUtil.substitute(Globalization.getString("Strengthen.91"),param1.name,param1.strengthLevelMax);
         var _loc4_:Template_Treasure = param1.template as Template_Treasure;
         var _loc6_:int = 0;
         while(_loc6_ < PROPERTY_MAX_NUM)
         {
            _loc5_ = this._propertyArr[_loc6_];
            switch(_loc6_)
            {
               case 0:
                  _loc5_.setPropertyData(_loc4_.baseLife,_loc4_.lifePL * param1.reinforce_level);
                  break;
               case 1:
                  _loc5_.setPropertyData(_loc4_.basePhyAtt,_loc4_.phyAttPL * param1.reinforce_level);
                  break;
               case 2:
                  _loc5_.setPropertyData(_loc4_.basePhyDef,_loc4_.phyDefPL * param1.reinforce_level);
                  break;
               case 3:
                  _loc5_.setPropertyData(_loc4_.baseKilAtt,_loc4_.kilAttPL * param1.reinforce_level);
                  break;
               case 4:
                  _loc5_.setPropertyData(_loc4_.baseKilDef,_loc4_.kilDefPL * param1.reinforce_level);
                  break;
               case 5:
                  _loc5_.setPropertyData(_loc4_.baseMagAtt,_loc4_.magAttPL * param1.reinforce_level);
                  break;
               case 6:
                  _loc5_.setPropertyData(_loc4_.baseMagDef,_loc4_.magDefPL * param1.reinforce_level);
            }
            _loc6_++;
         }
         var _loc7_:int = 0;
         for each(_loc5_ in this._propertyArr)
         {
            if(_loc5_.visible)
            {
               _loc5_.y = 146 + _loc7_ * 19;
               _loc7_++;
            }
         }
         _loc8_ = param1.strengthInfo;
         if(_loc8_ == null)
         {
            this._strengthMoreBtn.filters = [FilterLib.enbaleFilter];
            this._strengthMoreBtn.mouseEnabled = false;
            this._strengthBtn.filters = [FilterLib.enbaleFilter];
            this._strengthBtn.mouseEnabled = false;
            return;
         }
         this._costMc2.updateLabelValue(String(_loc8_[1]));
         var _loc10_:int = int(param1.reinforce_level);
         var _loc11_:Array = (param1.template as Template_Treasure).strengthProperty;
         _loc6_ = 1;
         while(_loc6_ <= _loc3_)
         {
            for each(_loc12_ in _loc11_)
            {
               if(_loc10_ + _loc6_ <= int(_loc12_.split("|")[0]))
               {
                  _loc9_ += int(_loc12_.split("|")[1]);
                  break;
               }
            }
            _loc6_++;
         }
         if(_loc3_ > 0)
         {
            this._costMc3.elementLable.text = StringUtil.substitute(Globalization.getString("Strengthen.102"),_loc3_);
            this._costMc3.updateLabelValue(String(_loc9_));
         }
         else
         {
            this._costMc3.elementLable.text = Globalization.getString("Strengthen.93");
            this._costMc3.updateLabelValue("");
         }
      }
      
      public function updateElementNum(param1:int) : void
      {
         this._costMc1.updateLabelValue(String(param1));
      }
      
      public function clearStrengTreasureInfo() : void
      {
         var _loc2_:TreasurePropertyStrengthMC = null;
         this._itemName.text = "";
         this._forgeLv.text = "";
         this._itemIcon.clearInfo();
         this._introMaxLabel.text = "";
         this._costMc2.updateLabelValue("");
         this._costMc3.updateLabelValue("");
         var _loc1_:int = 0;
         while(_loc1_ < PROPERTY_MAX_NUM)
         {
            _loc2_ = this._propertyArr[_loc1_];
            _loc2_.visible = false;
            _loc1_++;
         }
      }
   }
}

import flash.display.Sprite;
import flash.text.TextFormatAlign;
import game.manager.UIManager;
import mmo.ext.font.TextFormatLib;
import mmo.ui.control.UISkin;
import mmo.ui.control.label.Label;

class CostComponent extends Sprite
{
   
   public var elementLable:Label;
   
   private var _labelValue:Label;
   
   public function CostComponent(param1:String, param2:String = "")
   {
      var _loc4_:UISkin = null;
      super();
      var _loc3_:UISkin = UIManager.getUISkin("level_bg");
      _loc3_.setSize(160,20);
      addChild(_loc3_);
      this.elementLable = new Label(param1,TextFormatLib.format_0xFFB932_12px);
      addChild(this.elementLable);
      if(param2 != "")
      {
         _loc4_ = UIManager.getUISkin(param2);
         _loc4_.x = 3;
         _loc4_.y = 1;
         addChild(_loc4_);
         this.elementLable.x = 20;
      }
      else
      {
         this.elementLable.width = 60;
         this.elementLable.autoSize = TextFormatAlign.CENTER;
      }
      this._labelValue = new Label("",TextFormatLib.format_0xFFFFFF_12px_center);
      this._labelValue.x = 70;
      this._labelValue.width = 70;
      this._labelValue.autoSize = TextFormatAlign.CENTER;
      addChild(this._labelValue);
   }
   
   public function updateLabelValue(param1:String) : void
   {
      this._labelValue.text = param1;
   }
}
