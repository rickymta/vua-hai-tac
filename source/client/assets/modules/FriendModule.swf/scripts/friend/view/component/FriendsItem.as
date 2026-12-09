package friend.view.component
{
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.data.user.RolesManager;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class FriendsItem extends ItemRender
   {
      
      public var nameTF:Label;
      
      public var btn:ImgButton;
      
      public var sprite:Sprite;
      
      public var userID:int;
      
      private var url:String;
      
      private var isOnline:Boolean;
      
      private var headBitmap:Bitmap;
      
      public var userName:String;
      
      private var overBG:UISkin;
      
      private var levelTF:Label;
      
      private var orderBtn:Button;
      
      private var selectBG:UISkin;
      
      public function FriendsItem()
      {
         super();
         this.selectBG = UIManager.getUISkin("select_mask");
         this.selectBG.width = 174;
         this.selectBG.height = 28;
         this.selectBG.visible = false;
         addChild(this.selectBG);
         this.overBG = UIManager.getUISkin("select_mask_light");
         this.overBG.width = 174;
         this.overBG.height = 28;
         this.overBG.y = 2;
         this.overBG.visible = false;
         addChild(this.overBG);
         this.levelTF = new Label("",TextFormatLib.format_Verdana_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.levelTF.x = 30;
         this.levelTF.y = 6;
         this.levelTF.mouseEnabled = false;
         addChild(this.levelTF);
         this.nameTF = new Label("",TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         this.nameTF.x = 74;
         this.nameTF.y = 6;
         this.nameTF.mouseEnabled = false;
         addChild(this.nameTF);
         this.buttonMode = true;
         this.mouseEnabled = true;
         var _loc1_:Sprite = new Sprite();
         _loc1_.graphics.beginFill(16777215,0);
         _loc1_.graphics.drawRect(0,0,175,28);
         _loc1_.graphics.endFill();
         _loc1_.mouseEnabled = true;
         _loc1_.buttonMode = true;
         this.addChild(_loc1_);
         this.orderBtn = new Button(Globalization.getString("friend.25"),TextFormatLib.format_0xFFED89_12px,24,UIManager.getMultiUISkin("button3"));
         this.orderBtn.x = 146;
         this.orderBtn.y = 5;
         this.orderBtn.addEventListener(MouseEvent.CLICK,this.onOrderBtnHandler);
         this.addChild(this.orderBtn);
         addEventListener(MouseEvent.ROLL_OVER,this.onRollOver);
         addEventListener(MouseEvent.ROLL_OUT,this.onRollOut);
      }
      
      private function onOrderBtnHandler(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.ADD_FRIENDBYRECOMMEND,[this.userID]);
         param1.stopPropagation();
      }
      
      private function onRollOver(param1:MouseEvent) : void
      {
         this.overBG.visible = true;
      }
      
      private function onRollOut(param1:MouseEvent) : void
      {
         this.overBG.visible = false;
      }
      
      public function setItemInfo(param1:int, param2:String, param3:Boolean, param4:int, param5:int) : void
      {
         this.isOnline = param3;
         this.url = UrlManager.getSexUrl(RolesManager.instance.getSexIsMan(param4));
         Core.dataLib.load([this.url],this.onLoaderComplete);
         this.userID = param1;
         this.levelTF.text = "Lv." + param5;
         this.nameTF.setText(param2);
         this.userName = param2;
      }
      
      private function onLoaderComplete() : void
      {
         if(this.headBitmap != null)
         {
            this.removeChild(this.headBitmap);
         }
         this.headBitmap = Core.dataLib.getImg(this.url);
         this.headBitmap.x = 6;
         this.headBitmap.y = 4;
         this.addChild(this.headBitmap);
         if(this.isOnline)
         {
            this.headBitmap.filters = [];
         }
         else
         {
            this.headBitmap.filters = [FilterLib.enbaleFilter2];
         }
      }
      
      public function set selected(param1:Boolean) : void
      {
         this.selectBG.visible = param1;
      }
   }
}

