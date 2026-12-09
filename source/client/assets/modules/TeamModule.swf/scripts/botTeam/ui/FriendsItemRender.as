package botTeam.ui
{
   import botTeam.events.FriendsItemRenderEvent;
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.data.user.RolesManager;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   
   public class FriendsItemRender extends ItemRender
   {
      
      public var nameTF:Label;
      
      public var btn:ImgButton;
      
      public var sprite:Sprite;
      
      public var userID:int;
      
      private var url:String;
      
      private var headBitmap:Bitmap;
      
      public var userName:String;
      
      private var overBG:UISkin;
      
      private var levelTF:Label;
      
      private var checkBox:CheckBox;
      
      private var _enabled:Boolean;
      
      private var isGc:Boolean = false;
      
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
         this.checkBox = new CheckBox("");
         this.checkBox.mouseEnabled = this.checkBox.mouseChildren = false;
         this.checkBox.x = 158;
         this.checkBox.y = 8;
         addChild(this.checkBox);
         addEventListener(MouseEvent.ROLL_OVER,this.onRollOver);
         addEventListener(MouseEvent.ROLL_OUT,this.onRollOut);
         addEventListener(MouseEvent.CLICK,this.onClick);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         this.checkBox.isCheck = !this.checkBox.isCheck;
         dispatchEvent(new FriendsItemRenderEvent(FriendsItemRenderEvent.CHECK_CHANGE));
      }
      
      private function onRollOver(param1:MouseEvent) : void
      {
         this.overBG.visible = true;
      }
      
      private function onRollOut(param1:MouseEvent) : void
      {
         this.overBG.visible = false;
      }
      
      public function setItemInfo(param1:int, param2:String, param3:int, param4:int, param5:Boolean) : void
      {
         this.url = UrlManager.getSexUrl(RolesManager.instance.getSexIsMan(param3));
         Core.dataLib.load([this.url],this.onLoaderComplete);
         this.userID = param1;
         this.levelTF.text = "Lv." + param4;
         this.nameTF.setText(param2);
         this.userName = param2;
         this.checkBox.isCheck = param5;
      }
      
      private function onLoaderComplete() : void
      {
         if(this.isGc)
         {
            return;
         }
         if(this.headBitmap != null)
         {
            this.removeChild(this.headBitmap);
         }
         this.headBitmap = Core.dataLib.getImg(this.url);
         this.headBitmap.x = 6;
         this.headBitmap.y = 4;
         this.addChild(this.headBitmap);
      }
      
      public function get isChecked() : Boolean
      {
         return this.checkBox.isCheck;
      }
      
      public function get enabled() : Boolean
      {
         return this._enabled;
      }
      
      public function set enabled(param1:Boolean) : void
      {
         this._enabled = param1;
         if(this._enabled)
         {
            mouseEnabled = mouseChildren = true;
            filters = [];
         }
         else
         {
            mouseEnabled = mouseChildren = false;
            filters = [FilterLib.enbaleFilter2];
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.isGc = true;
      }
   }
}

