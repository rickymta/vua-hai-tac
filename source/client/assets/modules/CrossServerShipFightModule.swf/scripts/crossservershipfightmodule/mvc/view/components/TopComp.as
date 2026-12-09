package crossservershipfightmodule.mvc.view.components
{
   import com.greensock.TweenLite;
   import crossservershipfightmodule.mvc.view.utils.GL;
   import crossservershipfightmodule.mvc.view.utils.Texture;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import game.manager.UIManager;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import util.Globalization;
   
   public class TopComp extends UISprite
   {
      
      private var _leftFlexBtn:ImgButton;
      
      private var _rightFlexBtn:ImgButton;
      
      private var _textEvent:TextEvent;
      
      private var _infoContainer:Sprite;
      
      public var isOpen:Boolean = false;
      
      public var w:Number = 202;
      
      private var _topList:Vector.<TopItemComp> = new Vector.<TopItemComp>(10,true);
      
      private var _myScore:Label;
      
      private var _myWinStreak:Label;
      
      private var _myHonor:Label;
      
      private var _sc:ScrollPane;
      
      private var curTopArr:Array = [];
      
      public function TopComp()
      {
         var _loc5_:TopItemComp = null;
         super();
         this._leftFlexBtn = new ImgButton(UIManager.getMultiUISkin("btn_openUp"));
         this._leftFlexBtn.scaleX = -1;
         this._leftFlexBtn.x = 20;
         this.addChild(this._leftFlexBtn);
         this._leftFlexBtn.visible = false;
         this._leftFlexBtn.addEventListener(MouseEvent.CLICK,this.onClickFlexBtn);
         this._infoContainer = this.addChild(new Sprite()) as Sprite;
         this._infoContainer.x = 20;
         var _loc1_:UISkin = this._infoContainer.addChild(UIManager.getUISkin(Texture.TOP_BG)) as UISkin;
         _loc1_.setSize(210,204);
         var _loc2_:Label = new Label(GL.POINTS_TOP,TextFormatLib.format_0xffb932_12px);
         _loc2_.y = 6;
         _loc2_.width = this.w;
         _loc2_.autoSize = "center";
         this._infoContainer.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("split_line2");
         _loc3_.width = this.w;
         _loc3_.y = 30;
         this._infoContainer.addChild(_loc3_);
         var _loc4_:UISprite = new UISprite();
         this._sc = this._infoContainer.addChild(new ScrollPane(174,100)) as ScrollPane;
         this._sc.x = 6;
         this._sc.y = 34;
         this._sc.addToPane(_loc4_);
         var _loc6_:int = int(this._topList.length);
         var _loc7_:int = 0;
         while(_loc7_ < _loc6_)
         {
            if(_loc7_ == 0)
            {
               _loc5_ = new TopItemComp(TextFormatLib.format_verdana_0xff0000_12px);
            }
            else if(_loc7_ == 1)
            {
               _loc5_ = new TopItemComp(TextFormatLib.format_0x00A8FF_12px);
            }
            else if(_loc7_ == 2)
            {
               _loc5_ = new TopItemComp(TextFormatLib.format_Verdana_0xFFB932_12px);
            }
            else
            {
               _loc5_ = new TopItemComp(TextFormatLib.format_Verdana_0xFFFFFF_12px);
            }
            _loc5_.x = 0;
            _loc5_.y = _loc7_ * 20;
            _loc4_.addChild(_loc5_);
            this._topList[_loc7_] = _loc5_;
            _loc7_++;
         }
         _loc3_ = UIManager.getUISkin("split_line2");
         _loc3_.width = this.w;
         _loc3_.y = 134;
         this._infoContainer.addChild(_loc3_);
         var _loc8_:Label = this._infoContainer.addChild(new Label(GL.MY_POINTS + ":",TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc8_.x = 8;
         this._myScore = this._infoContainer.addChild(new Label("",TextFormatLib.format_0x00a8ff_12px)) as Label;
         this._myScore.x = _loc8_.x + _loc8_.textWidth + 6;
         _loc8_.y = this._myScore.y = 138;
         var _loc9_:Label = this._infoContainer.addChild(new Label(GL.MY_WIN_STREAK + ":",TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc9_.x = 8;
         this._myWinStreak = this._infoContainer.addChild(new Label("",TextFormatLib.format_0x00a8ff_12px)) as Label;
         this._myWinStreak.x = _loc9_.x + _loc9_.textWidth + 6;
         _loc9_.y = this._myWinStreak.y = 157;
         var _loc10_:Label = this._infoContainer.addChild(new Label(GL.MY_HONOR + ":",TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc10_.x = 8;
         this._myHonor = this._infoContainer.addChild(new Label("",TextFormatLib.format_0x00a8ff_12px)) as Label;
         this._myHonor.x = _loc10_.x + _loc10_.textWidth + 6;
         _loc10_.y = this._myHonor.y = 176;
         this._rightFlexBtn = new ImgButton(UIManager.getMultiUISkin("btn_packUp"));
         this._rightFlexBtn.scaleX = -1;
         this._rightFlexBtn.x = this.w;
         this.addChild(this._rightFlexBtn);
         this._rightFlexBtn.addEventListener(MouseEvent.CLICK,this.onClickFlexBtn);
         this._rightFlexBtn.y = this._leftFlexBtn.y = 6;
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
         var _loc4_:* = 0;
         if(param1 != null)
         {
            _loc2_ = param1.length - 1;
            if(_loc2_ > 9)
            {
               _loc2_ = 9;
            }
            if(this.curTopArr.length - 1 == _loc2_)
            {
               _loc4_ = _loc2_;
               while(_loc4_ > -1)
               {
                  if(this.curTopArr[_loc3_].score > param1[_loc3_].score)
                  {
                     return;
                  }
                  _loc4_--;
               }
            }
            _loc3_ = _loc2_;
            while(_loc3_ > -1)
            {
               if(String(param1[_loc3_].uname).indexOf(".s") == -1)
               {
                  this._topList[_loc3_].uName.htmlText = _loc3_ + 1 + ". " + param1[_loc3_].uname + ".s" + param1[_loc3_].server_id;
               }
               else
               {
                  this._topList[_loc3_].uName.htmlText = _loc3_ + 1 + ". " + param1[_loc3_].uname;
               }
               this._topList[_loc3_].points.text = Globalization.getString(GL.POINTS) + param1[_loc3_].score;
               this._topList[_loc3_].setToolTip(param1[_loc3_].server_name);
               _loc3_--;
            }
            this.curTopArr = param1;
            this._sc.nowUpdateUI();
         }
      }
      
      public function get myScore() : Label
      {
         return this._myScore;
      }
      
      public function get myWinStreak() : Label
      {
         return this._myWinStreak;
      }
      
      public function get myHonor() : Label
      {
         return this._myHonor;
      }
   }
}

