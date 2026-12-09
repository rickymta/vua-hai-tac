package controler.animation.baseAction
{
   import application.utils.GlowFilterHelper;
   import battleConfig.BattleConfiger;
   import display.RenderManager;
   import flash.display.Sprite;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.data.skill.SkillAndBuffXMLManager;
   import model.PlayerListModel;
   import model.PlayerModel;
   
   public final class BaseActionForShowSkillName extends BaseAction
   {
      
      private var _txt:TextField;
      
      private var _container:Sprite;
      
      private var _skillID:uint;
      
      private var _start:Point;
      
      private var _frame:uint;
      
      private var _currentFrame:uint = 0;
      
      private var _playerId:uint;
      
      public function BaseActionForShowSkillName(param1:Sprite, param2:uint, param3:uint, param4:uint = 45)
      {
         super();
         this._container = param1;
         this._skillID = param2;
         this._frame = param4;
         this._playerId = param3;
      }
      
      override public function start() : void
      {
         this.iniText();
         RenderManager.instance.addToRenderList(this);
         this.dispatchCompleteEvent();
      }
      
      override public function upDate() : void
      {
         if(this._currentFrame >= this._frame)
         {
            this.removeText();
            RenderManager.instance.removeFromRenderList(this);
            this.dispatchCompleteEvent();
         }
         ++this._currentFrame;
      }
      
      private function iniText() : void
      {
         var _loc3_:TextFormat = null;
         var _loc7_:uint = 0;
         var _loc1_:PlayerModel = PlayerListModel.instance.indexPlayer(this._playerId);
         if(_loc1_ == null)
         {
            return;
         }
         var _loc2_:String = SkillAndBuffXMLManager.indexSkillName(this._skillID);
         var _loc4_:Array = [];
         var _loc5_:Boolean = BattleConfiger.getInstance().isRageSkill(this._skillID);
         if(_loc5_)
         {
            _loc3_ = new TextFormat("宋体",14,16776981);
            _loc4_.push(new GlowFilter(7679744,1,2,2,10,1));
            _loc4_.push(new GlowFilter(10180864,1,5,5,2,1));
         }
         else
         {
            _loc3_ = new TextFormat("宋体",14,65535);
            _loc4_.push(new GlowFilter(13158,1,2,2,10,1));
            _loc4_.push(new GlowFilter(3368652,1,2,2,10,1));
         }
         this._txt = new TextField();
         if(this.deepStart > 0)
         {
            _loc7_ = this.deepStart + RenderManager.instance.getSameLineAnmiationNumber(this.yIndex);
            if(this._container.numChildren - 1 >= _loc7_)
            {
               this._container.addChildAt(this._txt,_loc7_);
            }
            else
            {
               this._container.addChild(this._txt);
            }
         }
         else
         {
            this._container.addChild(this._txt);
         }
         this._txt.selectable = false;
         this._txt.mouseEnabled = false;
         this._txt.defaultTextFormat = _loc3_;
         this._txt.text = _loc2_;
         var _loc6_:Point = _loc1_.playerUI.currentPosition.clone().add(new Point(0,_loc1_.playerUI.headPoint.y - 10));
         this._txt.x = _loc6_.x;
         this._txt.y = _loc6_.y;
         this._txt.filters = _loc4_;
      }
      
      private function removeText() : void
      {
         if(this._container)
         {
            if(this._txt)
            {
               if(this._txt.parent)
               {
                  this._txt.parent.removeChild(this._txt);
               }
               GlowFilterHelper.remove(this._txt);
               this._txt = null;
            }
            this._container = null;
         }
      }
      
      override public function dispose() : void
      {
         this.removeText();
         super.dispose();
      }
   }
}

