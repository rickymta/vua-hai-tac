package game.modules.allblue.ui
{
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.manager.UIManager;
   import game.modules.allblue.dataVO.SubordinateFishData;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.ScaleWindow;
   import util.Globalization;
   
   public class AllBlueNoticeWindow extends ScaleWindow
   {
      
      public static const NAME:String = "AllBlueNoticeWindow";
      
      private var _itemScrollPane:ScrollPane;
      
      private var _okBtn:Button;
      
      private var _goAllBlueBtn:Button;
      
      private var _closeBtn:ImgButton;
      
      public function AllBlueNoticeWindow()
      {
         super(UIManager.getUISkin("pane_bg_black"));
         this.setSize(430,320);
         this.isLive = false;
         var _loc1_:UISkin = UIManager.getUISkin("train_bg");
         _loc1_.x = 13;
         _loc1_.y = 15;
         _loc1_.width = 402;
         _loc1_.height = 248;
         addChild(_loc1_);
         this._itemScrollPane = new ScrollPane(390,230);
         this._itemScrollPane.x = 20;
         this._itemScrollPane.y = 25;
         addChild(this._itemScrollPane);
         this._goAllBlueBtn = new Button(Globalization.getString("allBlueFish.92"),null,75,UIManager.getMultiUISkin("battleHelp_Btn_change"));
         this._goAllBlueBtn.x = 176;
         this._goAllBlueBtn.y = 274;
         this.addChild(this._goAllBlueBtn);
         this._closeBtn = new ImgButton(UIManager.getMultiUISkin("button_close_red"));
         this._closeBtn.x = 403;
         this._closeBtn.y = -1;
         this.addChild(this._closeBtn);
         this._goAllBlueBtn.addEventListener(MouseEvent.CLICK,this.onClickToAllBlue);
         this._closeBtn.addEventListener(MouseEvent.CLICK,this.onClickOk);
      }
      
      private function onClickOk(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         this.close();
      }
      
      private function onClickToAllBlue(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         GameScene.enterScene(GameScene.ALLBLUE);
         this.close();
      }
      
      public function setSobornidateData(param1:Vector.<SubordinateFishData>) : void
      {
         var _loc4_:AllBlueNoticeItemUI = null;
         var _loc2_:int = int(param1.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = new AllBlueNoticeItemUI();
            _loc4_.setNoticeFishData(param1[_loc3_]);
            _loc4_.y = _loc3_ * 45;
            this._itemScrollPane.addToPaneAt(_loc4_,0);
            _loc3_++;
         }
         this._itemScrollPane.nowUpdateUI();
      }
      
      override public function get posHeight() : Number
      {
         return 320;
      }
   }
}

