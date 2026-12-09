package cruise.view.mc
{
   import cruise.manager.QuestionData;
   import cruise.view.mc.component.ForuitousAnswerItem;
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   
   public class FortuitousWin extends PopUpWindow
   {
      
      public static const WIN_NAME:String = "cruise.view.mc.FortuitousWin";
      
      private var _bg:UISkin;
      
      private var _topicLabel:Label;
      
      private var _contentLabel:Label;
      
      private var _split:UISkin;
      
      public function FortuitousWin()
      {
         super(472,289,UIManager.getUISkin("cruiseFortuitousBg"),false);
         this.setTitleImageData(UIManager.getUISkin("cruiseFortuitousTitle").bitmapData,33);
         this.isLive = false;
         this.initUI();
      }
      
      private function initUI() : void
      {
         this._topicLabel = new Label("",TextFormatLib.format_verdana_0x00FF00_14px);
         this._topicLabel.x = 80;
         this._topicLabel.y = 40;
         this._topicLabel.width = 316;
         this._topicLabel.wordWrap = true;
         pane.addChild(this._topicLabel);
         this._split = UIManager.getUISkin("line2");
         this._split.width = 316;
         this._split.x = 78;
         this._split.y = 64;
         pane.addChild(this._split);
         this._contentLabel = new Label("",TextFormatLib.format_0xffb932_12px);
         this._contentLabel.x = 80;
         this._contentLabel.y = 68;
         this._contentLabel.width = 306;
         this._contentLabel.wordWrap = true;
         pane.addChild(this._contentLabel);
      }
      
      private function onConfirmClick(param1:MouseEvent) : void
      {
         var _loc2_:ForuitousAnswerItem = param1.target as ForuitousAnswerItem;
         this.close();
         AppFacade.instance.sendNotification(NoticeConst.CS_ANSWER_CRUISE,_loc2_.id);
      }
      
      override public function show(param1:Object) : void
      {
         var _loc5_:ForuitousAnswerItem = null;
         var _loc2_:QuestionData = param1 as QuestionData;
         this._topicLabel.text = _loc2_.topicName;
         this._contentLabel.text = _loc2_.topicContent;
         var _loc3_:Number = this._contentLabel.y + this._contentLabel.height + 8;
         var _loc4_:int = 0;
         while(_loc4_ < 3)
         {
            _loc5_ = new ForuitousAnswerItem(_loc4_ + 1,_loc2_.question[_loc4_]);
            _loc5_.x = 80;
            _loc5_.y = _loc3_ + _loc4_ * 21;
            pane.addChild(_loc5_);
            _loc5_.addEventListener(MouseEvent.CLICK,this.onConfirmClick);
            _loc4_++;
         }
      }
   }
}

