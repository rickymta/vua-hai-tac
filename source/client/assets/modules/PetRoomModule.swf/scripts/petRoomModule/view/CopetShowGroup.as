package petRoomModule.view
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.BigPageNavigator;
   import mx.utils.StringUtil;
   import petRoomModule.event.MyEvent;
   import petRoomModule.view.ui.PetBgUI;
   import petRoomModule.view.ui.PetBtnUI;
   import petRoomModule.view.ui.PetImgUI;
   import util.Globalization;
   
   public class CopetShowGroup extends UISprite
   {
      
      public static const EVENT_PETINFO_REQ:String = "EVENT_PETINFO_REQ";
      
      private var bgBox:UIBox;
      
      private var imgBox:UIBox;
      
      private var btnBox:UIBox;
      
      private var cardContentSp:UISprite;
      
      public var curIndexText:Label;
      
      private var copetId:int;
      
      public var hasCopetsArr:Array = [];
      
      private var _horPage:BigPageNavigator;
      
      public function CopetShowGroup()
      {
         super();
         this.bgBox = this.createUIBox();
         this.imgBox = this.createUIBox();
         this.btnBox = this.createUIBox();
         this.cardContentSp = new UISprite();
         this.cardContentSp.x = 20;
         this.cardContentSp.y = 10;
         this.curIndexText = new Label("",TextFormatLib.format_0xFFB932_12px_songti);
         addChild(this.curIndexText);
         this.curIndexText.x = 250;
         this.curIndexText.y = 395;
      }
      
      public function setData(param1:int, param2:Array, param3:Boolean = false) : void
      {
         var _loc4_:String = null;
         var _loc5_:String = null;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:PetBgUI = null;
         var _loc14_:int = 0;
         var _loc15_:PetImgUI = null;
         var _loc16_:PetBtnUI = null;
         this.copetId = param1;
         this.hasCopetsArr = param2;
         if(this.copetId == 0)
         {
            _loc5_ = XmlManager.copetRoomXml.petattached_illustrations.attribute("id");
         }
         else
         {
            _loc4_ = "typeID_" + this.copetId;
            _loc5_ = XmlManager.copetRoomXml.petattached_illustrations.attribute(_loc4_);
         }
         var _loc6_:Array = _loc5_.split("|");
         var _loc7_:int;
         var _loc8_:int = _loc7_ = int(_loc6_.length);
         var _loc9_:int = int(MainData.getInstance().groupData.roleModle.level);
         this.bgBox.clearAllChild(this.bgBox);
         this.imgBox.clearAllChild(this.imgBox);
         this.btnBox.clearAllChild(this.btnBox);
         var _loc10_:int = 0;
         if(_loc8_ > 6)
         {
            if(!this._horPage)
            {
               this._horPage = new BigPageNavigator(485,55,UIManager.getMultiUISkin("prizeLeftArrow"),UIManager.getMultiUISkin("prizeRightArrow"));
               this._horPage.x = 20;
               this._horPage.y = 180;
               this.addChild(this._horPage);
               this._horPage.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
            }
            this._horPage.totalPage = Math.ceil(_loc8_ / 6);
            if(this._horPage)
            {
               this._horPage.visible = true;
            }
            if(param3)
            {
               this._horPage.currentPage = 1;
            }
            _loc11_ = int(this._horPage.currentPage);
            _loc12_ = int(this._horPage.totalPage);
            _loc10_ = (_loc11_ - 1) * 6;
            _loc8_ = _loc11_ == _loc12_ ? _loc8_ : int(_loc11_ * 6);
         }
         else if(this._horPage)
         {
            this._horPage.visible = false;
         }
         while(_loc10_ < _loc8_)
         {
            _loc13_ = new PetBgUI();
            this.bgBox.addChild(_loc13_);
            param1 = int(_loc6_[_loc10_]);
            _loc14_ = this.hasCopetsArr.indexOf(int(_loc6_[_loc10_]));
            _loc15_ = new PetImgUI();
            this.imgBox.addChild(_loc15_);
            _loc15_.setData(param1,_loc14_);
            _loc15_.icon.addEventListener(MouseEvent.CLICK,this.onPetInfoHandler);
            _loc16_ = new PetBtnUI();
            this.btnBox.addChild(_loc16_);
            _loc16_.setData(param1,_loc14_);
            _loc10_++;
         }
         if(_loc11_ == 0)
         {
            _loc11_ = 1;
         }
         this.curIndexText.htmlText = StringUtil.substitute(Globalization.getString("cardActivityAct.6"),_loc11_);
      }
      
      public function onPetInfoHandler(param1:MouseEvent) : void
      {
         var _loc2_:MyEvent = new MyEvent(EVENT_PETINFO_REQ);
         var _loc3_:Object = new Object();
         _loc3_ = param1.target.parent;
         _loc2_.obj = _loc3_;
         this.dispatchEvent(_loc2_);
      }
      
      public function onPageChange(param1:PageNavigatorEvent) : void
      {
         this.setData(this.copetId,this.hasCopetsArr,false);
      }
      
      override public function get height() : Number
      {
         return 48;
      }
      
      private function createUIBox() : UIBox
      {
         var _loc1_:UIBox = new UIBox();
         _loc1_.leftSpace = 0;
         _loc1_.topSpace = 4;
         _loc1_.lineMaxChildrenNumber = 3;
         _loc1_.rowMaxChildrenNumber = 2;
         _loc1_.rowSpace = 3;
         _loc1_.x = 48;
         _loc1_.y = 45;
         addChild(_loc1_);
         return _loc1_;
      }
   }
}

