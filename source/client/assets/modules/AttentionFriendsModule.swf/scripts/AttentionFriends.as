package
{
   import events.HttpGetDataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.Environment;
   import game.manager.UIManager;
   import game.mvc.module.IModulePart;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.label.Label;
   import net.HttpConnect;
   
   public class AttentionFriends extends UISprite implements IModulePart
   {
      
      private var btn_right:Button;
      
      private var btn_left:Button;
      
      private var box:UIBox;
      
      private var lineMax:int = 5;
      
      private var users:Array;
      
      private var curpage:int;
      
      private var maxPage:int;
      
      private var btn_radio:SwitchButton;
      
      private var connect:HttpConnect;
      
      public function AttentionFriends()
      {
         var _loc3_:HttpConnect = null;
         super();
         this.curpage = 1;
         var _loc1_:UISkin = UIManager.getUISkin("renren_box_bg");
         _loc1_.x = 20;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("renren_txt1");
         _loc1_.x = 50;
         _loc1_.y = 8;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("renren_txt2");
         _loc1_.x = 314;
         _loc1_.y = 8;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("renren_txt3");
         _loc1_.x = 414;
         _loc1_.y = 8;
         addChild(_loc1_);
         this.box = new UIBox();
         this.box.x = 80;
         this.box.y = 35;
         this.box.lineMaxChildrenNumber = this.lineMax;
         this.box.rowMaxChildrenNumber = 1;
         this.box.rowSpace = 25;
         addChild(this.box);
         this.btn_right = new Button("",null,16,UIManager.getMultiUISkin("renren_btn_page"));
         this.btn_right.x = 510;
         this.btn_right.y = 32;
         this.btn_right.addEventListener(MouseEvent.CLICK,this.clickRightHandler);
         this.btn_right.enabled = false;
         addChild(this.btn_right);
         this.btn_left = new Button("",null,16,UIManager.getMultiUISkin("renren_btn_page"));
         this.btn_left.scaleX = -1;
         this.btn_left.x = 55;
         this.btn_left.y = 32;
         this.btn_left.addEventListener(MouseEvent.CLICK,this.clickLeftHandler);
         this.btn_left.enabled = false;
         addChild(this.btn_left);
         this.btn_radio = new SwitchButton(UIManager.getMultiUISkin("renren_btn_redio"));
         this.btn_radio.y = 462;
         this.btn_radio.x = 190;
         addChild(this.btn_radio);
         var _loc2_:Label = new Label("感谢您对人人热血海贼王的关注！",TextFormatLib.format_0xFFFFFF_12px);
         _loc2_.x = 226;
         _loc2_.y = 460;
         addChild(_loc2_);
         this.connect = new HttpConnect();
         this.connect.doConnect(HttpConnect.renren);
         this.connect.addEventListener(HttpGetDataEvent.HTTP_RESULTDATA,this.getUsersHandler);
         this.btn_radio.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
         if(Environment.loadingParams.hasOwnProperty("attentionUrl"))
         {
            _loc3_ = new HttpConnect();
            _loc3_.doConnect(Environment.loadingParams.attentionUrl);
         }
         addEventListener(Event.ADDED_TO_STAGE,this.addedHandler);
      }
      
      private function resizeHandler(param1:Event) : void
      {
         this.x = Core.stgW - this.width - 20;
      }
      
      private function addedHandler(param1:Event) : void
      {
         this.x = Core.stgW - this.width - 20;
         stage.addEventListener(Event.RESIZE,this.resizeHandler);
      }
      
      private function clickRightHandler(param1:MouseEvent) : void
      {
         if(this.curpage < this.maxPage)
         {
            ++this.curpage;
            this.freshPage();
         }
      }
      
      private function clickLeftHandler(param1:MouseEvent) : void
      {
         if(this.curpage > 1)
         {
            --this.curpage;
            this.freshPage();
         }
      }
      
      private function getUsersHandler(param1:HttpGetDataEvent) : void
      {
         this.users = param1.data as Array;
         this.maxPage = Math.ceil(this.users.length / this.lineMax);
         this.freshPage();
      }
      
      private function freshPage() : void
      {
         var _loc3_:UserHeadMC = null;
         this.box.clearAllChild(this.box);
         var _loc1_:int = (this.curpage - 1) * this.lineMax;
         var _loc2_:int = this.curpage * this.lineMax;
         while(_loc1_ < _loc2_)
         {
            if(this.users[_loc1_])
            {
               _loc3_ = new UserHeadMC();
               if(String(this.users[_loc1_].user_name).length > 5)
               {
                  _loc3_.label_name.text = String(this.users[_loc1_].user_name).substr(0,5) + "…";
               }
               else
               {
                  _loc3_.label_name.text = this.users[_loc1_].user_name;
               }
               _loc3_.setImg(this.users[_loc1_].user_img);
               this.box.addChild(_loc3_);
            }
            _loc1_++;
         }
         if(this.maxPage > this.curpage)
         {
            this.btn_right.enabled = true;
         }
         else
         {
            this.btn_right.enabled = false;
         }
         if(this.curpage > 1)
         {
            this.btn_left.enabled = true;
         }
         else
         {
            this.btn_left.enabled = false;
         }
      }
      
      override public function dispose() : void
      {
         this.users = null;
         this.connect = null;
      }
      
      public function show(param1:Object) : void
      {
      }
      
      public function close() : void
      {
      }
   }
}

