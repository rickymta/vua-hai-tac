package controler.animation.baseAction
{
   import battleConfig.BattleConfiger;
   import controler.animation.ADT.AttackADT;
   import controler.animation.ADT.DefenseADTList;
   import flash.display.MovieClip;
   import mmo.Core;
   import model.PlayerListModel;
   import model.PlayerModel;
   import sourceManager.SourceManager;
   import util.DisplayHelper;
   
   public class BaseActionForPlayKillBar extends BaseAction
   {
      
      private var _attADT:AttackADT;
      
      private var _defenseADT:DefenseADTList;
      
      private var _uid:uint;
      
      protected var mc:MovieClip;
      
      public function BaseActionForPlayKillBar()
      {
         super();
      }
      
      override public function start() : void
      {
         var _loc1_:Object = null;
         var _loc2_:PlayerModel = null;
         var _loc3_:String = null;
         if(BattleConfiger.showAnimation)
         {
            _loc1_ = this._defenseADT.getAllChildrenPersonList();
            _loc2_ = PlayerListModel.instance.indexPlayer(this._uid);
            if(_loc2_ != null)
            {
               _loc3_ = SourceManager.instance.getRageSkillName(_loc2_.materialName);
               this.mc = SourceManager.instance.getMovieClipAnimation(_loc3_);
               if(this.mc != null)
               {
                  this.mc.mouseChildren = false;
                  this.mc.mouseEnabled = false;
                  this.mc.tabEnabled = false;
                  SourceManager.instance.killBarLayer.addChild(this.mc);
                  this.mc.gotoAndStop(this.mc.totalFrames - 1);
                  this.mc.gotoAndStop(1);
                  this.mc.addFrameScript(this.mc.totalFrames - 1,this.onPlayEnd);
                  if(_loc2_.teamid == 2)
                  {
                     DisplayHelper.flopAto_1(this.mc);
                     this.mc.x = Core.stgW;
                  }
                  else
                  {
                     DisplayHelper.flopAto1(this.mc);
                     this.mc.x = 0;
                  }
                  this.mc.gotoAndPlay(2);
               }
            }
            this._defenseADT = null;
            this._attADT = null;
         }
         this.dispatchCompleteEvent();
      }
      
      public function get uid() : uint
      {
         return this._uid;
      }
      
      public function set uid(param1:uint) : void
      {
         this._uid = param1;
      }
      
      override public function dispose() : void
      {
         if(this.mc)
         {
            this.mc.addFrameScript(this.mc.totalFrames - 1,null);
            this.mc.stop();
            DisplayHelper.removeFromStage(this.mc);
            this.mc = null;
         }
      }
      
      private function onPlayEnd() : void
      {
         this.mc.addFrameScript(this.mc.totalFrames - 1,null);
         this.mc.stop();
         if(this.mc)
         {
            DisplayHelper.removeFromStage(this.mc);
            this.mc = null;
         }
      }
      
      public function get attADT() : AttackADT
      {
         return this._attADT;
      }
      
      public function set attADT(param1:AttackADT) : void
      {
         this._attADT = param1;
      }
      
      public function get defenseADT() : DefenseADTList
      {
         return this._defenseADT;
      }
      
      public function set defenseADT(param1:DefenseADTList) : void
      {
         this._defenseADT = param1;
      }
   }
}

