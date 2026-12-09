package control.baseAction
{
   import display.TalkWordsUI;
   import flash.display.Sprite;
   import flash.geom.Point;
   import manager.RenderManagerTW;
   import mmo.ui.control.UISkin;
   import util.DisplayHelper;
   
   public final class WarActionForShowSkillName extends AbWarBattleAction
   {
      
      public var _txt:TalkWordsUI;
      
      public var container:Sprite;
      
      public var _skillID:uint;
      
      public var _start:Point;
      
      public var _frame:uint;
      
      public var _currentFrame:uint = 0;
      
      public var text:String;
      
      public var speaker:String;
      
      public var uiSkin:UISkin;
      
      private var yStart:int;
      
      public function WarActionForShowSkillName()
      {
         super();
      }
      
      override public function start() : void
      {
         if(Boolean(this.container) && Boolean(this._start))
         {
            this.iniText();
            this.yStart = this._txt.y;
            RenderManagerTW.instance.addToRenderList(this);
         }
         else
         {
            this.dispose();
            RenderManagerTW.instance.removeFromRenderList(this);
            this.dispatchEndEvt();
         }
      }
      
      override public function upDate() : void
      {
         if(this._currentFrame < this._frame)
         {
            if(Math.abs(this.yStart - this._txt.y) < 60)
            {
               --this._txt.y;
            }
         }
         else
         {
            this.dispose();
            RenderManagerTW.instance.removeFromRenderList(this);
            this.dispatchEndEvt();
         }
         ++this._currentFrame;
      }
      
      private function iniText() : void
      {
         DisplayHelper.removeFromStage(this._txt);
         this._txt = new TalkWordsUI();
         this._txt.speaker = this.speaker;
         this._txt.content = this.text;
         this.container.addChild(this._txt);
         this._txt.y = this._start.y - 80;
         this._txt.show();
         this._txt.x = this._start.x - this._txt.width / 2;
      }
      
      private function removeText() : void
      {
         if(this.container)
         {
            this.container = null;
         }
         if(this._txt)
         {
            DisplayHelper.removeFromStage(this._txt);
            this._txt.dispose();
            this._txt = null;
         }
      }
      
      override public function dispose() : void
      {
         this.removeText();
         super.dispose();
      }
   }
}

