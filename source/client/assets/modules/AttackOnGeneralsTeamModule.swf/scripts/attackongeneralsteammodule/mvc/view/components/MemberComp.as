package attackongeneralsteammodule.mvc.view.components
{
   import attackongeneralsteammodule.mvc.model.vo.MemberVO;
   import attackongeneralsteammodule.mvc.view.utils.Texture;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   
   public class MemberComp extends UISprite
   {
      
      public static const EVENT_VIEW_USER_INFO:String = "eventViewUserInfo";
      
      public static const BTN_UP:String = "btnUpMemberComp";
      
      public static const BTN_DOWN:String = "btnDownMemberComp";
      
      public static const BTN_DEL:String = "btnDelMemberComp";
      
      private var _typeIcons:Vector.<UISkin>;
      
      private var _level:Label;
      
      private var _name:Label;
      
      private var _fightForce:Label;
      
      private var _btnUp:ImgButton;
      
      private var _btnDown:ImgButton;
      
      private var _btnDel:ImgButton;
      
      private var _data:MemberVO;
      
      public function MemberComp()
      {
         super();
         var _loc1_:UISkin = addChild(UIManager.getUISkin("AttackOnGeneralsTeamLine")) as UISkin;
         _loc1_.setSize(300,2);
         _loc1_.y = 25;
         var _loc2_:int = 3;
         this._typeIcons = new Vector.<UISkin>(_loc2_,true);
         var _loc3_:Array = [Texture.LEADER,Texture.BOY,Texture.GIRL];
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            this._typeIcons[_loc4_] = addChild(UIManager.getUISkin(_loc3_[_loc4_])) as UISkin;
            _loc4_++;
         }
         this._level = addChild(new Label("",TextFormatLib.format_0xFFED89_12px)) as Label;
         this._level.x = 25;
         this._name = addChild(new Label("",TextFormatLib.format_0xFFED89_12px)) as Label;
         this._name.x = 75;
         this._fightForce = addChild(new Label("",TextFormatLib.format_0xFFF600_12px)) as Label;
         this._fightForce.x = 230;
         this._level.y = this._name.y = this._fightForce.y = 4;
         this._btnUp = addChild(new ImgButton(UIManager.getMultiUISkin(Texture.BTN_UP))) as ImgButton;
         this._btnUp.x = 165;
         this._btnUp.y = 5;
         this._btnUp.name = BTN_UP;
         this._btnDown = addChild(new ImgButton(UIManager.getMultiUISkin(Texture.BTN_DOWN))) as ImgButton;
         this._btnDown.x = 185;
         this._btnDown.y = 5;
         this._btnDown.name = BTN_DOWN;
         this._btnDel = addChild(new ImgButton(UIManager.getMultiUISkin(Texture.BTN_DEL))) as ImgButton;
         this._btnDel.x = 205;
         this._btnDel.y = 7;
         this._btnDel.name = BTN_DEL;
      }
      
      public function setData(param1:MemberVO, param2:Boolean) : void
      {
         var _loc3_:int = 0;
         while(_loc3_ < 3)
         {
            this._typeIcons[_loc3_].visible = Boolean(_loc3_ == param1.type);
            _loc3_++;
         }
         this._level.text = "Lv." + param1.level;
         if(param1.isSelf)
         {
            this._name.htmlText = param1.name;
         }
         else
         {
            this._name.htmlText = param1.linkName;
         }
         this._fightForce.text = param1.fightForce;
         if(Boolean(param1.type) && param2)
         {
            this._btnUp.visible = param1.up;
            this._btnDown.visible = param1.down;
            this._btnDel.visible = true;
         }
         else
         {
            this._btnUp.visible = false;
            this._btnDown.visible = false;
            this._btnDel.visible = false;
         }
         this._data = param1;
      }
      
      public function get data() : MemberVO
      {
         return this._data;
      }
   }
}

