package allBlue.view.component
{
   import flash.events.MouseEvent;
   import game.behavior.BehaviorManager;
   import game.behavior.ForbidenSomeMouseEventAtInteractiveObject;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class FriendListItem extends UISprite
   {
      
      public static const ICON_WIDTH:int = 52;
      
      private var _friendId:int;
      
      private var _userIcon:Icon;
      
      private var _userName:Label;
      
      private var _stealBtn:ImgButton;
      
      private var _willBtn:ImgButton;
      
      public var conquerBtn:Button;
      
      private var _selBg:UISkin;
      
      private var _overBg:UISkin;
      
      private var _isSelect:Boolean;
      
      public var isConquest:Boolean = false;
      
      public var friendName:String;
      
      public function FriendListItem()
      {
         super();
         this._overBg = UIManager.getUISkin("selected_general");
         this._overBg.setSize(172,60);
         this._overBg.x = -4;
         this._overBg.y = -4;
         this.addChild(this._overBg);
         this._overBg.visible = false;
         this._selBg = UIManager.getUISkin("select_mask");
         this._selBg.setSize(166,54);
         this.addChild(this._selBg);
         this._selBg.visible = false;
         var _loc1_:UISkin = UIManager.getUISkin("black_bg");
         _loc1_.x = 4;
         _loc1_.y = 4;
         this.addChild(_loc1_);
         this._userIcon = new Icon();
         this._userIcon.x = 1;
         this._userIcon.y = 1;
         this.addChild(this._userIcon);
         this._userName = new Label("",TextFormatLib.format_0xffb932_12px);
         this._userName.x = ICON_WIDTH;
         this._userName.y = 4;
         this.addChild(this._userName);
         this._stealBtn = new ImgButton(UIManager.getMultiUISkin("stealFishBtn"));
         this._stealBtn.x = 54;
         this._stealBtn.y = 23;
         this.addChild(this._stealBtn);
         this._stealBtn.mouseEnabled = false;
         this._stealBtn.setToolTip(Globalization.getString("allBlueFish.43"),UISprite.RIGHT_BOTTOM);
         this._willBtn = new ImgButton(UIManager.getMultiUISkin("willFishBtn"));
         this._willBtn.x = 85;
         this._willBtn.y = 23;
         this.addChild(this._willBtn);
         this._willBtn.mouseEnabled = false;
         this._willBtn.setToolTip(Globalization.getString("allBlueFish.44"),UISprite.RIGHT_BOTTOM);
         this.conquerBtn = new Button(Globalization.getString("allBlueFish.89"),null,24,UIManager.getMultiUISkin("button3"));
         this.conquerBtn.x = 115;
         this.conquerBtn.y = 25;
         this.addChild(this.conquerBtn);
         this.addEventListener(MouseEvent.ROLL_OVER,this.onRollHandler);
         this.addEventListener(MouseEvent.ROLL_OUT,this.onRollHandler);
      }
      
      private function onRollHandler(param1:MouseEvent) : void
      {
         if(this._isSelect)
         {
            return;
         }
         switch(param1.type)
         {
            case MouseEvent.ROLL_OVER:
               this._overBg.visible = true;
               this.buttonMode = true;
               break;
            case MouseEvent.ROLL_OUT:
               this._overBg.visible = false;
               this.buttonMode = false;
         }
      }
      
      public function setFriendData(param1:String, param2:int, param3:String, param4:Boolean, param5:Boolean, param6:int) : void
      {
         this._userIcon.setData("bitmaps/heroHeads/" + param1);
         this._userName.text = StringUtil.substitute("Lv.{0} {1}",param2,param3);
         this.friendName = param3;
         this._stealBtn.visible = param4;
         this._willBtn.visible = param5;
         switch(param6)
         {
            case 0:
               this.conquerBtn.text = Globalization.getString("allBlueFish.90");
               this.isConquest = false;
               this.conquerBtn.filters = [];
               this.conquerBtn.unSetToolTip();
               BehaviorManager.getInstance().removeBehavior(ForbidenSomeMouseEventAtInteractiveObject,this.conquerBtn);
               break;
            case 1:
               this.conquerBtn.text = Globalization.getString("allBlueFish.89");
               this.isConquest = true;
               this.conquerBtn.filters = [];
               this.conquerBtn.unSetToolTip();
               BehaviorManager.getInstance().removeBehavior(ForbidenSomeMouseEventAtInteractiveObject,this.conquerBtn);
               break;
            case 2:
               this.conquerBtn.text = Globalization.getString("allBlueFish.89");
               this.isConquest = false;
               this.conquerBtn.filters = [FilterLib.enbaleFilter];
               this.conquerBtn.setToolTip(Globalization.getString("allBlueFish.91"));
               BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,this.conquerBtn,MouseEvent.MOUSE_DOWN,MouseEvent.CLICK);
         }
      }
      
      public function get friendId() : int
      {
         return this._friendId;
      }
      
      public function set friendId(param1:int) : void
      {
         this._friendId = param1;
      }
      
      public function get isSelect() : Boolean
      {
         return this._isSelect;
      }
      
      public function set isSelect(param1:Boolean) : void
      {
         this._overBg.visible = false;
         this._isSelect = param1;
         if(param1)
         {
            this._selBg.visible = true;
         }
         else
         {
            this._selBg.visible = false;
         }
      }
   }
}

