package friend.view.component
{
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.openSwitch.OpenSwitchEnum;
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
   
   public class FriendsItemRender extends ItemRender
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
      
      public function FriendsItemRender()
      {
         super();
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
         this.orderBtn = new Button(Globalization.getString("friend.22"),TextFormatLib.format_0xFFED89_12px,24,UIManager.getMultiUISkin("button3"));
         this.orderBtn.x = 146;
         this.orderBtn.y = 5;
         this.orderBtn.addEventListener(MouseEvent.CLICK,this.onOrderBtnHandler);
         this.addChild(this.orderBtn);
         addEventListener(MouseEvent.ROLL_OVER,this.onRollOver);
         addEventListener(MouseEvent.ROLL_OUT,this.onRollOut);
      }
      
      private function onOrderBtnHandler(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         AppFacade.instance.sendNotification(NoticeConst.GETORDERBYID,[this.userName,this.userID]);
      }
      
      private function onRollOver(param1:MouseEvent) : void
      {
         this.overBG.visible = true;
      }
      
      private function onRollOut(param1:MouseEvent) : void
      {
         this.overBG.visible = false;
      }
      
      public function setItemInfo(param1:int, param2:String, param3:Boolean, param4:int, param5:int, param6:int, param7:int) : void
      {
         this.isOnline = param3;
         this.url = UrlManager.getSexUrl(RolesManager.instance.getSexIsMan(param4));
         Core.dataLib.load([this.url],this.onLoaderComplete);
         this.userID = param1;
         this.levelTF.text = "Lv." + param5;
         this.nameTF.setText(param2);
         this.userName = param2;
         if(param6 == MainData.getInstance().userData.group_id)
         {
            if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step31))
            {
               this.orderBtn.visible = true;
               if(param7 == 0)
               {
                  this.orderBtn.filters = [FilterLib.enbaleFilter];
               }
               else
               {
                  this.orderBtn.filters = [];
               }
            }
            else
            {
               this.orderBtn.visible = false;
            }
         }
         else
         {
            this.orderBtn.visible = false;
         }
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
   }
}

