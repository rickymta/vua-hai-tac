package game.modules.arena
{
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.manager.UIManager;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.window.ScaleWindow;
   import util.Globalization;
   
   public class ArenaNoticeWindow extends ScaleWindow
   {
      
      public static const NAME:String = "ArenaNoticeWindow";
      
      private var line1:ArenaNoticeHistoryItemUI;
      
      private var line2:ArenaNoticeHistoryItemUI;
      
      private var line3:ArenaNoticeHistoryItemUI;
      
      private var box:UIBox;
      
      public var group_bg:UISkin;
      
      public var okButton:Button;
      
      public var gotoAtenaButton:Button;
      
      public var quit:ImgButton;
      
      public function ArenaNoticeWindow()
      {
         super(UIManager.getUISkin("pane_bg_black"));
         this.setSize(430,154);
         this.addUI();
      }
      
      private function addUI() : void
      {
         this.group_bg = UIManager.getUISkin("train_bg");
         this.group_bg.x = 13;
         this.group_bg.y = 15;
         this.group_bg.width = 402;
         this.group_bg.height = 92;
         this.addChild(this.group_bg);
         this.box = new UIBox();
         this.addChild(this.box);
         this.box.styleToRow();
         this.box.x = 7;
         this.box.y = 28;
         this.line1 = new ArenaNoticeHistoryItemUI();
         this.line2 = new ArenaNoticeHistoryItemUI();
         this.line3 = new ArenaNoticeHistoryItemUI();
         this.box.addChild(this.line1);
         this.box.addChild(this.line2);
         this.box.addChild(this.line3);
         this.okButton = new Button(Globalization.getString("preciouseInherit.17"),null,120,UIManager.getMultiUISkin("button_big"));
         this.okButton.x = 108;
         this.okButton.y = 111;
         this.okButton.width = 75;
         this.okButton.height = 30;
         this.addChild(this.okButton);
         this.gotoAtenaButton = new Button(Globalization.getString("preciouseInherit.28"),null,120,UIManager.getMultiUISkin("battleHelp_Btn_change"));
         this.gotoAtenaButton.x = 248;
         this.gotoAtenaButton.y = 111;
         this.gotoAtenaButton.width = 75;
         this.gotoAtenaButton.height = 30;
         this.addChild(this.gotoAtenaButton);
         this.quit = new ImgButton(UIManager.getMultiUISkin("button_close_red"));
         this.quit.x = 403;
         this.quit.y = -1;
         this.addChild(this.quit);
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         var _loc2_:Vector.<ArenaNoticeData> = param1 as Vector.<ArenaNoticeData>;
         var _loc3_:int = 1;
         while(_loc3_ <= 3)
         {
            if(_loc2_.length >= _loc3_)
            {
               (this["line" + _loc3_] as ArenaNoticeHistoryItemUI).data = _loc2_[_loc3_ - 1];
            }
            else
            {
               (this["line" + _loc3_] as ArenaNoticeHistoryItemUI).visible = false;
            }
            _loc3_++;
         }
         this.gotoAtenaButton.addEventListener(MouseEvent.CLICK,this.onClickToArena);
         this.quit.addEventListener(MouseEvent.CLICK,this.onClickOk);
         this.okButton.addEventListener(MouseEvent.CLICK,this.onClickOk);
      }
      
      protected function onClickOk(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         this.close();
      }
      
      protected function onClickToArena(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         GameScene.enterScene(GameScene.GAMEARENA);
         this.close();
      }
   }
}

