package devilfruittreemodule.mvc.view.components
{
   import devilfruittreemodule.mvc.view.utils.GL;
   import devilfruittreemodule.mvc.view.utils.Texture;
   import flash.text.TextField;
   import flash.text.TextFieldAutoSize;
   import game.data.*;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.ChineseString;
   import util.TextStyle;
   
   public class SendComp extends PopUpWindow
   {
      
      public static const NAME:String = "devilfruittreemodule.mvc.view.components.SendComp";
      
      public static const BTN_OPTION_SEND_COMP:String = "btnOptionSendComp";
      
      public static const BTN_RESET_SEND_COMP:String = "btnResetSendComp";
      
      public static const BTN_CONFIRM_SEND_COMP:String = "btnConfirmSendComp";
      
      public static const BTN_CANCEL_SEND_COMP:String = "btnCancelSendComp";
      
      private var _optionBTNS:Vector.<Button>;
      
      private var _input:TextField;
      
      private var _inputTip:Label;
      
      private var _donation:int;
      
      private var _options:Vector.<int>;
      
      private var _type:int;
      
      private var _ratio:int;
      
      private var _inputTitle:Label;
      
      private var _units:Vector.<String>;
      
      private var _max:Number;
      
      private var _bg:UISkin;
      
      private var optionBG:UISkin;
      
      private var inputBG:UISkin;
      
      private var reset:Button;
      
      private var confirm:Button;
      
      private var cancel:Button;
      
      public function SendComp()
      {
         super(306,212);
         isLive = true;
         this._units = Vector.<String>([GL.GOLD,GL.BELLY]);
         this._units.fixed = true;
         this._bg = addChild(UIManager.getUISkin(Texture.PANE_BG_LIGHT)) as UISkin;
         this._bg.x = 6;
         this._bg.y = 30;
         this._bg.setSize(292,136);
         this.optionBG = addChild(UIManager.getUISkin(Texture.TRAIN_BG)) as UISkin;
         this.optionBG.x = 16;
         this.optionBG.y = 40;
         this.optionBG.setSize(272,64);
         this._inputTitle = addChild(new Label("",TextFormatLib.format_0xFFB932_12px)) as Label;
         this._inputTitle.x = 90;
         this._inputTitle.y = 111;
         this.inputBG = addChild(UIManager.getUISkin(Texture.TEXT_BG_4)) as UISkin;
         this.inputBG.x = 132;
         this.inputBG.y = 110;
         this.inputBG.setSize(82,22);
         this._input = addChild(new Label("",TextFormatLib.format_0xffb932_12px_verdana_center)) as Label;
         this._input.x = 132;
         this._input.y = 111;
         this._input.autoSize = TextFieldAutoSize.CENTER;
         this._input.width = 82;
         this._input.height = 18;
         this._inputTip = addChild(new Label("",TextFormatLib.format_0xFFB932_12px)) as Label;
         this._inputTip.x = 14;
         this._inputTip.y = 136;
         this._inputTip.autoSize = TextFieldAutoSize.CENTER;
         this._inputTip.width = 277;
         this.reset = addChild(new Button(GL.RESET,null,40,UIManager.getMultiUISkin(Texture.BTN_TOPMENU))) as Button;
         this.reset.x = 224;
         this.reset.y = 110;
         this.reset.name = BTN_RESET_SEND_COMP;
         this.confirm = addChild(new Button(GL.CONFIRM,null,80)) as Button;
         this.confirm.x = 60;
         this.cancel = addChild(new Button(GL.CANCEL,null,80)) as Button;
         this.cancel.x = 168;
         this.confirm.y = this.cancel.y = 170;
         this.confirm.name = BTN_CONFIRM_SEND_COMP;
         this.cancel.name = BTN_CANCEL_SEND_COMP;
      }
      
      public function initData(param1:int, param2:int, param3:Vector.<int>, param4:Number) : void
      {
         var unit:String;
         var i:int = 0;
         var len:int = 0;
         var j:int = 0;
         var type:int = param1;
         var ratio:int = param2;
         var options:Vector.<int> = param3;
         var max:Number = param4;
         this._type = type;
         this._ratio = ratio;
         this._options = options;
         this._max = max;
         unit = this._units[this._type - 1];
         setTitleImageData(UIManager.getUISkin(Texture.DONATE_TITLE + this._type).bitmapData);
         this._inputTitle.text = unit + "：";
         this.setSize(306,212);
         this._bg.setSize(292,136);
         this.optionBG.setSize(272,64);
         this._inputTitle.y = 111;
         this.inputBG.y = 110;
         this._input.y = 111;
         this.reset.y = 110;
         this._inputTip.y = 136;
         this.confirm.y = this.cancel.y = 170;
         if(this._optionBTNS)
         {
            i = 0;
            while(i < this._optionBTNS.length)
            {
               this.removeChild(this._optionBTNS[i]);
               i++;
            }
         }
         if(type == 1)
         {
            if(int(XmlManager.vipConfing.vip.(@level == MainData.getInstance().userData.vip)[0].@daimonappleVipgold) == 0)
            {
               len = 4;
               this._optionBTNS = new Vector.<Button>(len,false);
               i = 0;
               while(i < len)
               {
                  this._optionBTNS[i] = addChild(new Button("",null,52,UIManager.getMultiUISkin(Texture.OPTION + i))) as Button;
                  this._optionBTNS[i].x = 30 + 62 * i;
                  this._optionBTNS[i].y = 46;
                  i++;
               }
               i = this._optionBTNS.length - 1;
               while(i > -1)
               {
                  this._optionBTNS[i].text = "+" + ChineseString.desNumbyScale(this._options[i]);
                  this._optionBTNS[i].name = BTN_OPTION_SEND_COMP + TextStyle.CHAR_UNDERLINE + this._options[i];
                  i--;
               }
            }
            else
            {
               this.setSize(306,272);
               this._bg.setSize(292,196);
               this.optionBG.setSize(272,124);
               this._inputTitle.y = 171;
               this.inputBG.y = 170;
               this._input.y = 171;
               this.reset.y = 170;
               this._inputTip.y = 196;
               this.confirm.y = this.cancel.y = 230;
               len = 8;
               this._optionBTNS = new Vector.<Button>(len,false);
               j = 0;
               while(j < 2)
               {
                  i = 0;
                  while(i < 4)
                  {
                     if(j == 0)
                     {
                        this._optionBTNS[i + j * 4] = addChild(new Button("",null,52,UIManager.getMultiUISkin(Texture.OPTION + i))) as Button;
                     }
                     else
                     {
                        this._optionBTNS[i + j * 4] = addChild(new Button("",null,52,UIManager.getMultiUISkin(Texture.OPTION_B + i))) as Button;
                     }
                     this._optionBTNS[i + j * 4].x = 30 + 62 * i;
                     this._optionBTNS[i + j * 4].y = 46 + 62 * j;
                     i++;
                  }
                  j++;
               }
               i = this._optionBTNS.length - 1;
               while(i > -1)
               {
                  this._optionBTNS[i].text = "+" + ChineseString.desNumbyScale(this._options[i]);
                  this._optionBTNS[i].name = BTN_OPTION_SEND_COMP + TextStyle.CHAR_UNDERLINE + this._options[i];
                  i--;
               }
            }
         }
         else
         {
            len = 4;
            this._optionBTNS = new Vector.<Button>(len,false);
            i = 0;
            while(i < len)
            {
               this._optionBTNS[i] = addChild(new Button("",null,52,UIManager.getMultiUISkin(Texture.OPTION + i))) as Button;
               this._optionBTNS[i].x = 30 + 62 * i;
               this._optionBTNS[i].y = 46;
               i++;
            }
            i = this._optionBTNS.length - 1;
            while(i > -1)
            {
               this._optionBTNS[i].text = "+" + ChineseString.desNumbyScale(this._options[i]);
               this._optionBTNS[i].name = BTN_OPTION_SEND_COMP + TextStyle.CHAR_UNDERLINE + this._options[i];
               i--;
            }
         }
         this._input.text = "0";
         this._checkInput();
      }
      
      private function _checkInput() : void
      {
         var _loc1_:int = int(this._input.text);
         if(_loc1_ > this._max)
         {
            _loc1_ = this._max;
         }
         this._input.text = String(_loc1_);
         this._donation = int(_loc1_ / (this._ratio / 10000));
         this._inputTip.htmlText = StringUtil.substitute(GL.SEND_TIP,_loc1_ + this._units[this._type - 1],this._donation);
      }
      
      public function update(param1:String = null) : void
      {
         if(param1)
         {
            this._input.text = param1;
            this._checkInput();
         }
         else
         {
            this._input.text = "0";
            this._checkInput();
         }
      }
      
      override public function show(param1:Object) : void
      {
         this._checkInput();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
      
      public function get donation() : int
      {
         return this._donation;
      }
      
      public function get input() : TextField
      {
         return this._input;
      }
      
      public function get type() : int
      {
         return this._type;
      }
   }
}

