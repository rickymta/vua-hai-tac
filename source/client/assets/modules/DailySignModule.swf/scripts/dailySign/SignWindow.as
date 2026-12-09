package dailySign
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.behavior.BehaviorManager;
   import game.behavior.ForbidenSomeMouseEventAtInteractiveObject;
   import game.data.MainData;
   import game.data.gift.SignData;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class SignWindow extends PopUpWindow
   {
      
      public static const NAME:String = "SignWindow";
      
      private var box:UIBox;
      
      public var btn_up:Button;
      
      private var mc:MovieClip;
      
      public function SignWindow()
      {
         super(508,522);
         isLive = false;
         setTitleImageData(AssetManager.getImgData("loginReward"));
         var _loc1_:UISprite = new UISprite();
         _loc1_.x = 8;
         _loc1_.y = 40;
         var _loc2_:UISkin = UIManager.getUISkin("sign_box");
         _loc1_.addChild(_loc2_);
         this.box = new UIBox();
         this.box.leftSpace = 0;
         this.box.topSpace = 0;
         this.box.lineMaxChildrenNumber = 1;
         this.box.rowMaxChildrenNumber = 7;
         this.box.lineSpace = 9;
         this.box.y = 34;
         this.box.x = 95;
         _loc1_.addChild(this.box);
         this.btn_up = new Button(Globalization.getString("Gl.72"),TextFormatLib.format_0xFFB932_12px,88);
         this.btn_up.x = 210;
         this.btn_up.y = 442;
         this.btn_up.enabled = false;
         _loc1_.addChild(this.btn_up);
         addChild(_loc1_);
         AppFacade.instance.registerMediator(new SignWindowMediator(this));
      }
      
      public function setData(param1:SignData, param2:int) : void
      {
         var xmlL:XML = null;
         var i:uint = 0;
         var slot:DailySignSlot = null;
         var data:SignData = param1;
         var userLv:int = param2;
         this.box.clearAllChild(this.box);
         this.btn_up.enabled = true;
         xmlL = XmlManager.signXML.children().(@id == data.id + 1)[0];
         if(xmlL == null)
         {
            this.btn_up.filters = [FilterLib.enbaleFilter];
            this.mc && this.mc.parent && this.btn_up.parent.removeChild(this.mc);
            this.mc = null;
            this.btn_up.setToolTip(Globalization.getString("sign.19"));
            BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,this.btn_up,MouseEvent.CLICK);
         }
         else if(userLv >= xmlL.@level)
         {
            this.btn_up.filters = [];
            this.mc = this.mc || AssetManager.getMc("DailySign_UpMC");
            this.mc.mouseEnabled = false;
            this.mc.mouseChildren = false;
            this.mc.x = this.btn_up.x;
            this.mc.y = this.btn_up.y;
            this.mc.parent || this.btn_up.parent.addChild(this.mc);
            this.btn_up.setToolTip(Globalization.getString("sign.20"));
            BehaviorManager.getInstance().removeBehavior(ForbidenSomeMouseEventAtInteractiveObject,this.btn_up);
         }
         else
         {
            this.btn_up.filters = [FilterLib.enbaleFilter];
            this.mc && this.mc.parent && this.btn_up.parent.removeChild(this.mc);
            this.mc = null;
            this.btn_up.setToolTip(StringUtil.substitute(Globalization.getString("sign.21"),xmlL.@level));
            BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,this.btn_up,MouseEvent.CLICK);
         }
         i = 1;
         while(i < 8)
         {
            slot = new DailySignSlot();
            slot.addEventListener(DailySignSlot.EVENT_SIGN,this.signHandler);
            if(i <= data.step)
            {
               slot.setData(i,DailySignSlot.STATE_RECEIVED,data.id);
            }
            else if(i == data.step + 1)
            {
               if(data.canSign)
               {
                  slot.setData(i,DailySignSlot.STATE_CAN_RECEIVE,data.id);
               }
               else
               {
                  slot.setData(i,DailySignSlot.STATE_CLOSE,data.id);
               }
            }
            else if(i > data.step)
            {
               slot.setData(i,DailySignSlot.STATE_CLOSE,data.id);
            }
            this.box.addChild(slot);
            i++;
         }
      }
      
      private function signHandler(param1:Event) : void
      {
         dispatchEvent(param1);
      }
      
      override public function show(param1:Object) : void
      {
         this.setData(MainData.getInstance().signData,MainData.getInstance().groupData.roleModle.level);
      }
      
      private function sign_timeChangeHandler(param1:Object) : void
      {
         this.setData(MainData.getInstance().signData,MainData.getInstance().groupData.roleModle.level);
      }
      
      override public function dispose() : void
      {
         if(this.mc)
         {
            this.mc.stop();
            this.mc.parent || this.btn_up.parent.addChild(this.mc);
            this.mc = null;
         }
         super.dispose();
         AppFacade.instance.removeMediator(SignWindowMediator.NAME);
      }
   }
}

