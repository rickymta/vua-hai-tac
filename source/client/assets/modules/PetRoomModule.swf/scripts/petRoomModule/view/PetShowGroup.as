package petRoomModule.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.BigPageNavigator;
   import mx.utils.StringUtil;
   import petRoomModule.event.MyEvent;
   import petRoomModule.view.ui.PetBgUI;
   import petRoomModule.view.ui.PetBtnUI;
   import petRoomModule.view.ui.PetImgUI;
   import util.Globalization;
   
   public class PetShowGroup extends UISprite
   {
      
      public static const EVENT_PETINFO_REQ:String = "EVENT_PETINFO_REQ";
      
      private var _titleBg:UISkin;
      
      private var bgBox:UIBox;
      
      private var imgBox:UIBox;
      
      private var btnBox:UIBox;
      
      private var _horPage:BigPageNavigator;
      
      private var _petId:int;
      
      public var _curIndexText:Label;
      
      private var _cardContentSp:Sprite;
      
      private var CURRENTPAGE_MAX_NUM:int = 6;
      
      public var hasPetsArr:Array = [];
      
      public function PetShowGroup()
      {
         super();
         this.bgBox = this.createUIBox();
         this.imgBox = this.createUIBox();
         this.btnBox = this.createUIBox();
         this._cardContentSp = new Sprite();
         this._cardContentSp.x = 20;
         this._cardContentSp.y = 10;
         this._curIndexText = new Label("",TextFormatLib.format_0xFFB932_12px_songti);
         addChild(this._curIndexText);
         this._curIndexText.x = 250;
         this._curIndexText.y = 395;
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
         this._petId = param1;
         this.hasPetsArr = param2;
         if(this._petId == 0)
         {
            _loc5_ = XmlManager.petRoomXML.pet_illustrations.attribute("id");
         }
         else
         {
            _loc4_ = "typeID_" + this._petId;
            _loc5_ = XmlManager.petRoomXML.pet_illustrations.attribute(_loc4_);
         }
         var _loc6_:Array = _loc5_.split("|");
         var _loc7_:int;
         var _loc8_:int = _loc7_ = int(_loc6_.length);
         var _loc9_:int = int(MainData.getInstance().groupData.roleModle.level);
         this.bgBox.clearAllChild(this.bgBox);
         this.imgBox.clearAllChild(this.imgBox);
         this.btnBox.clearAllChild(this.btnBox);
         var _loc10_:int = 0;
         if(_loc8_ > this.CURRENTPAGE_MAX_NUM)
         {
            if(!this._horPage)
            {
               this._horPage = new BigPageNavigator(485,55,UIManager.getMultiUISkin("prizeLeftArrow"),UIManager.getMultiUISkin("prizeRightArrow"));
               this._horPage.x = 20;
               this._horPage.y = 180;
               this.addChild(this._horPage);
               this._horPage.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
            }
            this._horPage.totalPage = Math.ceil(_loc8_ / this.CURRENTPAGE_MAX_NUM);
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
            _loc10_ = (_loc11_ - 1) * this.CURRENTPAGE_MAX_NUM;
            _loc8_ = _loc11_ == _loc12_ ? _loc8_ : int(_loc11_ * this.CURRENTPAGE_MAX_NUM);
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
            _loc14_ = this.hasPetsArr.indexOf(int(_loc6_[_loc10_]));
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
         this._curIndexText.htmlText = StringUtil.substitute(Globalization.getString("cardActivityAct.6"),_loc11_);
      }
      
      public function onPetInfoHandler(param1:MouseEvent) : void
      {
         var _loc2_:MyEvent = new MyEvent(EVENT_PETINFO_REQ);
         var _loc3_:Object = new Object();
         _loc3_.obj = param1.target.parent;
         _loc2_.obj = _loc3_;
         this.dispatchEvent(_loc2_);
      }
      
      public function onPageChange(param1:PageNavigatorEvent) : void
      {
         this.setData(this._petId,this.hasPetsArr,false);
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

