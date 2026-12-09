package game.modules.groupwar.warinfo.view.components
{
   import com.greensock.TweenLite;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.modules.MenuInfo;
   import game.modules.groupwar.utils.GL;
   import game.modules.user.UserBaseInfoGroup;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class TopComp extends UISprite
   {
      
      public static const MAX_LIST_NUM:int = 11;
      
      private var _leftFlexBtn:ImgButton;
      
      private var _rightFlexBtn:ImgButton;
      
      private var _textEvent:TextEvent;
      
      private var _infoContainer:Sprite;
      
      private var _topList:Vector.<TopItemComp> = new Vector.<TopItemComp>(11,true);
      
      public var isOpen:Boolean = false;
      
      public var w:Number = 220;
      
      public function TopComp()
      {
         var _loc4_:TopItemComp = null;
         super();
         this._leftFlexBtn = new ImgButton(UIManager.getMultiUISkin("btn_openUp"));
         this._leftFlexBtn.scaleX = -1;
         this._leftFlexBtn.x = 20;
         this.addChild(this._leftFlexBtn);
         this._leftFlexBtn.visible = false;
         this._leftFlexBtn.addEventListener(MouseEvent.CLICK,this.onClickFlexBtn);
         this._infoContainer = new Sprite();
         this._infoContainer.x = 20;
         this.addChild(this._infoContainer);
         var _loc1_:UISkin = UIManager.getUISkin("black_bg");
         _loc1_.setSize(this.w,300);
         this._infoContainer.addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString(GL.POINTS_TOP),TextFormatLib.format_0xffb932_12px);
         _loc2_.y = 6;
         _loc2_.width = this.w;
         _loc2_.autoSize = "center";
         this._infoContainer.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("split_line2");
         _loc3_.width = this.w;
         _loc3_.y = 30;
         this._infoContainer.addChild(_loc3_);
         var _loc5_:int = 0;
         while(_loc5_ < MAX_LIST_NUM)
         {
            if(_loc5_ == 0)
            {
               _loc4_ = new TopItemComp(TextFormatLib.format_verdana_0xff0000_12px);
            }
            else if(_loc5_ == 1)
            {
               _loc4_ = new TopItemComp(TextFormatLib.format_0x00A8FF_12px);
            }
            else if(_loc5_ == 2)
            {
               _loc4_ = new TopItemComp(TextFormatLib.format_Verdana_0xFFB932_12px);
            }
            else if(_loc5_ == 10)
            {
               _loc4_ = new TopItemComp(TextFormatLib.format_Verdana_0x00FF00_12px,0);
            }
            else
            {
               _loc4_ = new TopItemComp(TextFormatLib.format_Verdana_0xFFFFFF_12px);
            }
            _loc4_.x = 8;
            _loc4_.y = 40 + _loc5_ * 22;
            this._infoContainer.addChild(_loc4_);
            this._topList[_loc5_] = _loc4_;
            _loc4_.uName.addEventListener(TextEvent.LINK,this.onLinkHandler);
            _loc4_.addEventListener(MouseEvent.CLICK,this.onClickHandler);
            _loc5_++;
         }
         this._rightFlexBtn = new ImgButton(UIManager.getMultiUISkin("btn_packUp"));
         this._rightFlexBtn.scaleX = -1;
         this._rightFlexBtn.x = this.w;
         this.addChild(this._rightFlexBtn);
         this._rightFlexBtn.addEventListener(MouseEvent.CLICK,this.onClickFlexBtn);
         this._rightFlexBtn.y = this._leftFlexBtn.y = 4;
      }
      
      private function onClickHandler(param1:MouseEvent) : void
      {
         var _loc3_:int = 0;
         var _loc4_:Point = null;
         var _loc2_:TopItemComp = param1.currentTarget as TopItemComp;
         if(param1.target == _loc2_.uName)
         {
            if(this._textEvent != null)
            {
               if(int(this._textEvent.text) == MainData.getInstance().userData.uid)
               {
                  return;
               }
               _loc3_ = _loc2_.uName.text.indexOf(".");
               UserBaseInfoGroup.instance.addUserBaseInfo(int(this._textEvent.text),_loc2_.uName.text.substring(_loc3_ + 1));
               _loc4_ = this.localToGlobal(new Point(this.mouseX,this.mouseY));
               MenuInfo.show(_loc4_.x,_loc4_.y,int(this._textEvent.text),[MenuInfo.SHOWINFO,MenuInfo.ADDFRIEND,MenuInfo.CHAT_PRIVATE,MenuInfo.SHIELD]);
            }
            this._textEvent = null;
         }
      }
      
      private function onLinkHandler(param1:TextEvent) : void
      {
         this._textEvent = param1;
         param1.stopPropagation();
      }
      
      private function onClickFlexBtn(param1:MouseEvent) : void
      {
         var _loc2_:ImgButton = param1.target as ImgButton;
         switch(_loc2_)
         {
            case this._rightFlexBtn:
               this.fold();
               break;
            case this._leftFlexBtn:
               TweenLite.to(this,0.2,{"x":Core.stgW - this.w});
               this._leftFlexBtn.visible = false;
               this._rightFlexBtn.visible = true;
               this.isOpen = true;
         }
      }
      
      public function fold() : void
      {
         TweenLite.to(this,0.2,{"x":Core.stgW - 20});
         this._rightFlexBtn.visible = false;
         this._leftFlexBtn.visible = true;
         this.isOpen = false;
      }
      
      public function updateTop(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc3_:* = 0;
         if(param1 != null)
         {
            _loc2_ = param1.length - 1;
            if(_loc2_ > 9)
            {
               _loc2_ = 9;
            }
            _loc3_ = _loc2_;
            while(_loc3_ > -1)
            {
               this._topList[_loc3_].uName.htmlText = "<u><a href=\'event:" + param1[_loc3_].uid + "\'>" + (_loc3_ + 1) + "." + param1[_loc3_].uname + "</a></u>";
               this._topList[_loc3_].points.text = Globalization.getString(GL.POINTS) + param1[_loc3_].score;
               _loc3_--;
            }
         }
      }
      
      public function setMyScore(param1:int, param2:String = null) : void
      {
         if(param2)
         {
            this._topList[10].uName.text = param2;
         }
         this._topList[10].points.text = Globalization.getString(GL.MY_POINTS) + "：" + param1;
      }
   }
}

