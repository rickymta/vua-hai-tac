package mail.view.component
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mail.events.CustomEvent;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.utils.AutoLoadBmp;
   import util.time.TimeManager;
   
   public class MailItem extends ItemRender
   {
      
      public var nameTF:Label;
      
      public var sprite:Sprite;
      
      public var contextTF:Label;
      
      public var mailID:int;
      
      private var closeBtn:ImgButton;
      
      public var consignee:String;
      
      public var sender_uid:int;
      
      public var sender_uname:String;
      
      public var subject:String;
      
      public var recv_time:String;
      
      private var maskskin:UISkin;
      
      private var overskin:UISkin;
      
      private var bgskin:UISkin;
      
      private var _url:String;
      
      private var bitmap:AutoLoadBmp;
      
      public var addresser:String;
      
      public var mailType:int;
      
      public function MailItem()
      {
         super();
         this.bgskin = UIManager.getUISkin("descBorder");
         this.bgskin.width = 265;
         this.bgskin.height = 55;
         this.addChild(this.bgskin);
         this.overskin = UIManager.getUISkin("text_bg_4_select");
         this.overskin.width = 265;
         this.overskin.height = 55;
         this.overskin.visible = false;
         this.addChild(this.overskin);
         this.maskskin = UIManager.getUISkin("selected_general");
         this.maskskin.width = 273;
         this.maskskin.height = 63;
         this.maskskin.x = -4;
         this.maskskin.y = -4;
         this.addChild(this.maskskin);
         this.select = false;
         var _loc1_:UISkin = UIManager.getUISkin("split_line");
         _loc1_.x = 52;
         _loc1_.y = 25;
         _loc1_.width = 210;
         this.addChild(_loc1_);
         this.nameTF = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.nameTF.x = 50;
         this.nameTF.y = 4;
         this.nameTF.width = 190;
         this.nameTF.height = 20;
         this.nameTF.mouseEnabled = false;
         this.addChild(this.nameTF);
         this.contextTF = new Label("",TextFormatLib.white_12px,[FilterLib.glow_0x272727],false);
         this.contextTF.x = 50;
         this.contextTF.y = 32;
         this.contextTF.width = 200;
         this.contextTF.height = 20;
         this.contextTF.mouseEnabled = false;
         this.addChild(this.contextTF);
         this.closeBtn = new ImgButton(UIManager.getMultiUISkin("btn_close"));
         this.closeBtn.x = this.width - 26;
         this.closeBtn.y = 3;
         this.addChild(this.closeBtn);
         this.addEventListener(MouseEvent.CLICK,this.onMouseClick);
         this.bitmap = new AutoLoadBmp();
         this.buttonMode = true;
         this.addEventListener(MouseEvent.ROLL_OVER,this.onRollOverHandler);
         this.addEventListener(MouseEvent.ROLL_OUT,this.onRollOutHandler);
      }
      
      private function onRollOverHandler(param1:MouseEvent) : void
      {
         if(!this.select)
         {
            this.overskin.visible = true;
         }
      }
      
      private function onRollOutHandler(param1:MouseEvent) : void
      {
         this.overskin.visible = false;
      }
      
      private function onLoadComplete() : void
      {
         this.bitmap.y = 4;
         this.bitmap.x = 2;
         addChildAt(this.bitmap,this.numChildren - 2);
      }
      
      public function setMailContext(param1:String, param2:String, param3:int, param4:int, param5:int = 0) : void
      {
         this.nameTF.htmlText = param1;
         this.contextTF.htmlText = param2;
         this.mailID = param3;
         var _loc6_:Date = TimeManager.setTimezoneOffset(param4 * 1000);
         this.recv_time = _loc6_.fullYear + "-" + this.getTime(_loc6_.month + 1) + "-" + this.getTime(_loc6_.date) + "   " + this.getTime(_loc6_.hours) + ":" + this.getTime(_loc6_.minutes) + ":" + this.getTime(_loc6_.seconds);
         if(param5 == 0)
         {
            this._url = "bitmaps/mailIcon/0.png";
         }
         else
         {
            this._url = "bitmaps/mailIcon/1.png";
         }
         this.bitmap.setUrl(this._url,this.onLoadComplete);
      }
      
      private function getTime(param1:int) : String
      {
         if(param1 < 10)
         {
            return "0" + param1;
         }
         return "" + param1;
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         if(param1.target == this.closeBtn)
         {
            AppFacade.instance.sendNotification(NoticeConst.DELETE_MAIL,this.mailID);
         }
         else
         {
            this._url = "bitmaps/mailIcon/1.png";
            this.bitmap.setUrl(this._url,this.onLoadComplete);
            this.dispatchEvent(new CustomEvent(CustomEvent.SELECTED,this.mailID));
         }
      }
      
      public function setMailInfo(param1:String, param2:String, param3:int, param4:int) : void
      {
         this.consignee = param1;
         this.subject = param2;
         this.sender_uid = param3;
         this.mailType = param4;
         if(param4 == 6)
         {
            this.closeBtn.visible = false;
         }
         else
         {
            this.closeBtn.visible = true;
         }
      }
      
      public function setAddresser(param1:String) : void
      {
         this.addresser = param1;
      }
      
      public function set select(param1:Boolean) : void
      {
         this.maskskin.visible = param1;
         this.bgskin.visible = !param1;
      }
      
      public function get select() : Boolean
      {
         return this.maskskin.visible;
      }
   }
}

