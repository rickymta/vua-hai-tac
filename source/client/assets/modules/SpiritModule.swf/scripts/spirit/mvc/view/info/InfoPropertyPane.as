package spirit.mvc.view.info
{
   import flash.text.TextFormat;
   import game.data.spirit.SpiritData;
   import game.data.spirit.SpiritManager;
   import game.items.ItemQualityInfo;
   import game.manager.UIManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.xmlParsers.affix.AffixManager;
   import game.xmlParsers.affix.IAffix;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class InfoPropertyPane extends UISprite
   {
      
      public var text_sort:Label;
      
      public var text_quality:Label;
      
      public var text_base:Label;
      
      public var text_extra1:Label;
      
      public var text_extra2:Label;
      
      public var label_train:Label;
      
      public var text_train:Label;
      
      public function InfoPropertyPane()
      {
         var _loc1_:UISkin = null;
         super();
         _loc1_ = UIManager.getUISkin("line2");
         _loc1_.setSize(180,2);
         addChild(_loc1_);
         _loc1_.x = 0;
         _loc1_.y = 19;
         _loc1_ = UIManager.getUISkin("line2");
         _loc1_.setSize(180,2);
         addChild(_loc1_);
         _loc1_.x = 0;
         _loc1_.y = 40;
         _loc1_ = UIManager.getUISkin("line2");
         _loc1_.setSize(180,2);
         addChild(_loc1_);
         _loc1_.x = 0;
         _loc1_.y = 61;
         this.createLabel(Globalization.getString("spirit.25"),"left",70,10,0,TextFormatLib.format_0xEBCE82_12px_6);
         this.text_sort = this.createLabel("","left",70,80,0,TextFormatLib.format_0xFFF000_12px);
         this.text_quality = this.createLabel("","left",70,80,21,TextFormatLib.format_0xFFFFFF_12px);
         this.text_base = this.createLabel("","left",70,80,42,TextFormatLib.format_0xFFFFFF_12px);
         this.text_extra1 = this.createLabel("","left",92,7,84,TextFormatLib.format_0x00FF00_12px_6);
         this.text_extra1.multiline = true;
         this.text_extra2 = this.createLabel("","left",92,109,84,TextFormatLib.format_0x00FF00_12px_6);
         this.text_extra2.multiline = true;
         this.label_train = this.createLabel("","center",176,4,166,TextFormatLib.format_0xFFFFFF_12px_center_6);
         this.label_train.multiline = true;
         this.label_train.wordWrap = true;
         this.text_train = this.createLabel("","center",184,0,210,TextFormatLib.format_0x00FF00_12px);
      }
      
      private function createLabel(param1:String, param2:String, param3:Number, param4:Number, param5:Number, param6:TextFormat) : Label
      {
         var _loc7_:Label = new Label(param1,param6,[FilterLib.glow_0x272727]);
         _loc7_.autoSize = param2;
         _loc7_.x = param4;
         _loc7_.y = param5;
         _loc7_.width = param3;
         addChild(_loc7_);
         return _loc7_;
      }
      
      public function setData(param1:SpiritData) : void
      {
         this.text_sort.text = param1.sort;
         var _loc2_:String = "<font color=\"" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(param1.quality)) + "\">" + Globalization.getString("spirit.26") + "</font>";
         this.text_quality.htmlText = StringUtil.substitute(_loc2_,param1.quality);
         this.setBaseProperty(param1);
         this.setExtraProperty(param1);
         this.setTrainText(param1);
      }
      
      private function setBaseProperty(param1:SpiritData) : void
      {
         var _loc2_:String = String(param1.base_property[0]);
         var _loc3_:int = int(_loc2_.split("|")[0]);
         var _loc4_:int = int(_loc2_.split("|")[1]);
         _loc4_ = _loc4_ + (param1.level - 1) * int(param1.grow_property[0]);
         var _loc5_:IAffix = AffixManager.creatAffix(_loc3_,_loc4_);
         this.text_base.htmlText = _loc5_.print();
      }
      
      private function setExtraProperty(param1:SpiritData) : void
      {
         var _loc4_:Label = null;
         var _loc6_:Object = null;
         var _loc7_:IAffix = null;
         this.text_extra1.htmlText = this.text_extra2.htmlText = "";
         var _loc2_:Array = SpiritManager.instance.getSpiritExtraPropertyList(param1);
         var _loc3_:String = "";
         var _loc5_:uint = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc6_ = _loc2_[_loc5_] as Object;
            _loc7_ = AffixManager.creatAffix(_loc6_.affix_id,_loc6_.affix_num);
            _loc4_ = _loc5_ < 4 ? this.text_extra1 : this.text_extra2;
            _loc3_ = _loc7_.print() + "\n";
            _loc4_.htmlText += _loc3_;
            _loc5_++;
         }
      }
      
      private function setTrainText(param1:SpiritData) : void
      {
         this.label_train.htmlText = this.text_train.htmlText = "";
         var _loc2_:Object = SpiritManager.instance.getNextSpiritExtraPropertyLevel(param1);
         if(!_loc2_)
         {
            return;
         }
         this.label_train.htmlText = StringUtil.substitute(Globalization.getString("spirit.27"),_loc2_.level);
         var _loc3_:XML = _loc2_.xml as XML;
         var _loc4_:IAffix = AffixManager.creatAffix(int(_loc3_.@affix_id),Number(_loc3_.@affix_num));
         this.text_train.htmlText = _loc4_.print();
      }
   }
}

