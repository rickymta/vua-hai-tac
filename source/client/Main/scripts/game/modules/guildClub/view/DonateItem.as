package game.modules.guildClub.view
{
   import flash.events.Event;
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.RadioButton;
   import mmo.ui.control.label.MultiLabel;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class DonateItem extends ItemRender
   {
      
      private var radioBtn:RadioButton;
      
      private var lbl:MultiLabel;
      
      public function DonateItem()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("text_bg");
         _loc1_.x = -10;
         _loc1_.width = 260;
         _loc1_.height = 50;
         addChild(_loc1_);
         this.radioBtn = new RadioButton("",TextFormatLib.format_0xFFD800_12,"btn_radio2",false,UIManager.getMultiUISkin("btn_radio2"));
         addChild(this.radioBtn);
         this.radioBtn.y = 10;
         var _loc2_:TextFormat = TextFormatLib.format_0xFFED89_12px;
         _loc2_.leading = 5;
         this.lbl = new MultiLabel(160,0,_loc2_);
         _loc2_.leading = 0;
         this.lbl.filters = [FilterLib.glow_0x272727];
         addChild(this.lbl);
         this.lbl.x = this.radioBtn.x + 100;
         this.radioBtn.addEventListener(ButtonEvent.Button_turnOn,this.clickRadio);
      }
      
      public function select() : void
      {
         this.radioBtn.isCheck = true;
      }
      
      private function clickRadio(param1:Event) : void
      {
         dispatchEvent(param1);
      }
      
      override public function setData(param1:Object, param2:Array = null) : void
      {
         this.data = param1;
         var _loc3_:XML = param1 as XML;
         this.radioBtn.text = StringUtil.substitute(Globalization.getString("Globalization.349"),param1[0]);
         var _loc4_:int = int(param1[1]);
         var _loc5_:int = MainData.getInstance().groupData.roleModle.level * (25 + param1[0] / 5);
         if(int(param1[0] / 20) == 0)
         {
            this.lbl.text = StringUtil.substitute(Globalization.getString("Globalization.399"),_loc4_,_loc5_);
         }
         else
         {
            this.lbl.text = StringUtil.substitute(Globalization.getString("Globalization.350"),int(param1[0] / 20),_loc4_,_loc5_);
         }
      }
   }
}

