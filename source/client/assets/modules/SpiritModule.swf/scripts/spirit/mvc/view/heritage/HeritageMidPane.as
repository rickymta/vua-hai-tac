package spirit.mvc.view.heritage
{
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.data.spirit.SpiritData;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.UIManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import spirit.mvc.SpiritUtil;
   import spirit.mvc.mc.TxtRadioButton;
   import util.ChineseString;
   import util.Globalization;
   
   public class HeritageMidPane extends UISprite
   {
      
      public var leftImage:HeritageImage;
      
      public var rightImage:HeritageImage;
      
      public var radio_item:TxtRadioButton;
      
      public var radio_gold:TxtRadioButton;
      
      public var btn_desc:Button;
      
      public var btn_heritage:Button;
      
      public var txt_notice_exp:Label;
      
      private var _leftSpirit:SpiritData;
      
      private var _rightSpirit:SpiritData;
      
      public function HeritageMidPane()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.setSize(470,381);
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("arrow");
         _loc1_.x = 221;
         _loc1_.y = 30;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("arrow");
         _loc1_.x = 221;
         _loc1_.y = 140;
         addChild(_loc1_);
         this.leftImage = new HeritageImage();
         this.leftImage.x = 35;
         this.leftImage.y = 15;
         addChild(this.leftImage);
         this.rightImage = new HeritageImage();
         this.rightImage.x = 255;
         this.rightImage.y = 15;
         addChild(this.rightImage);
         _loc1_ = UIManager.getUISkin("text_bg");
         _loc1_.setSize(414,22);
         _loc1_.x = 28;
         _loc1_.y = 234;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("text_bg");
         _loc1_.setSize(414,22);
         _loc1_.x = 28;
         _loc1_.y = 269;
         addChild(_loc1_);
         var _loc2_:String = "spiritHeritageCost";
         this.radio_item = new TxtRadioButton("",TextFormatLib.format_0xFFB932_12px,TextFormatLib.format_0xFFB932_12px,_loc2_,25);
         this.radio_item.x = 125;
         this.radio_item.y = 235;
         addChild(this.radio_item);
         this.radio_gold = new TxtRadioButton(Globalization.getString("petSys.80"),TextFormatLib.format_0xFFB932_12px,TextFormatLib.format_0xFFB932_12px,_loc2_,25);
         this.radio_gold.x = 125;
         this.radio_gold.y = 270;
         addChild(this.radio_gold);
         this.btn_desc = new Button(Globalization.getString("petSys.82"),null,70,UIManager.getMultiUISkin("button_big"));
         this.btn_desc.x = 125;
         this.btn_desc.y = 334;
         addChild(this.btn_desc);
         this.btn_heritage = new Button(Globalization.getString("petSys.83"),null,70,UIManager.getMultiUISkin("button_big"));
         this.btn_heritage.x = 275;
         this.btn_heritage.y = 334;
         addChild(this.btn_heritage);
         this.txt_notice_exp = new Label("",TextFormatLib.format_0xFF0000_12px,[FilterLib.glow_0x272727]);
         this.txt_notice_exp.autoSize = TextFieldAutoSize.CENTER;
         this.txt_notice_exp.x = 55;
         this.txt_notice_exp.y = 305;
         this.txt_notice_exp.width = 360;
         addChild(this.txt_notice_exp);
      }
      
      public function clearSelect() : void
      {
         this.setLeftSpirit(null);
         this.setRightSpirit(null);
      }
      
      public function setRadioData(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc5_:IBasicInterface = ItemManager.getInstance().getItemTemplate(param1.toString());
         var _loc6_:String = _loc5_.name;
         this.radio_item.text = _loc6_;
         var _loc7_:String = "<font color=\"" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(_loc5_.quality)) + "\">" + _loc5_.name + "</font>";
         this.radio_item.setAddTxt(StringUtil.substitute(Globalization.getString("petSys.79"),"  " + _loc7_ + "  " + param3 + "/" + param2));
         this.radio_item.name = "" + SpiritUtil.HRITAGE_COST_ITEM + "|" + param1 + "|" + param2;
         this.radio_gold.setAddTxt(StringUtil.substitute(Globalization.getString("petSys.81"),param4));
         this.radio_gold.name = "" + SpiritUtil.HRITAGE_COST_GOLD + "|" + param4;
         var _loc8_:TxtRadioButton = this.getDefaultRadio();
         _loc8_.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
      }
      
      private function getDefaultRadio() : TxtRadioButton
      {
         if(this.radio_item.isCheck)
         {
            return this.radio_item;
         }
         if(this.radio_gold.isCheck)
         {
            return this.radio_gold;
         }
         return this.radio_item;
      }
      
      public function setLeftSpirit(param1:SpiritData) : void
      {
         this._leftSpirit = param1;
         this.leftImage.setData(param1);
      }
      
      public function setRightSpirit(param1:SpiritData) : void
      {
         this._rightSpirit = param1;
         this.rightImage.setData(param1);
      }
      
      public function setOverExpTxt(param1:int) : void
      {
         if(param1 > 0)
         {
            this.txt_notice_exp.text = StringUtil.substitute(Globalization.getString("spirit.73"),ChineseString.numFloorToString(param1,100000));
         }
         else
         {
            this.txt_notice_exp.text = "";
         }
      }
   }
}

