package controler.animation.baseAction
{
   import controler.BattleConstNames;
   import controler.EventBrige;
   import customEvent.PlayerPropertyChange;
   import game.data.skill.SkillAndBuffXMLManager;
   
   public class BaseActionForRageChange extends BaseAction implements IIgnorable
   {
      
      private var _rageList:Array;
      
      public var skill:uint;
      
      public var buff:uint;
      
      public var isBuff:Boolean;
      
      private var _uid:uint;
      
      private var _isUp:Boolean;
      
      public function BaseActionForRageChange()
      {
         super();
      }
      
      public function pushRageData(param1:uint, param2:int) : void
      {
         this._uid = param1;
         this._isUp = param2 > 0;
         !this._rageList && (this._rageList = new Array());
         this._rageList.push({
            "uid":param1,
            "value":param2
         });
      }
      
      override public function start() : void
      {
         var _loc1_:uint = 0;
         var _loc2_:uint = 0;
         var _loc3_:BaseActionForIgnoreAnimationToRole = null;
         var _loc4_:Object = null;
         var _loc5_:PlayerPropertyChange = null;
         if(Boolean(this._rageList) && this._rageList.length >= 1)
         {
            _loc1_ = this._rageList.length;
            _loc2_ = 0;
            while(_loc2_ < _loc1_)
            {
               _loc4_ = this._rageList[_loc2_];
               if(_loc4_.hasOwnProperty("value") && _loc4_.change != 0 && _loc4_.hasOwnProperty("uid"))
               {
                  _loc5_ = new PlayerPropertyChange();
                  _loc5_.uid = _loc4_.uid;
                  _loc5_.changeValue = _loc4_.value;
                  _loc5_.changePropertyType = BattleConstNames.RAGE_CHANGE;
                  EventBrige.instance.dispatchEvent(_loc5_);
               }
               _loc2_++;
            }
            if(this.skill > 0 && Boolean(SkillAndBuffXMLManager.hasSkill(this.skill)) && SkillAndBuffXMLManager.indexSkillHitTipEffect(this.skill) != "")
            {
               if(this._isUp)
               {
                  _loc3_ = new BaseActionForIgnoreAnimationToRole(this._uid,SkillAndBuffXMLManager.indexSkillHitTipEffect(this.skill),1);
               }
               else
               {
                  _loc3_ = new BaseActionForIgnoreAnimationToRole(this._uid,SkillAndBuffXMLManager.indexSkillHitTipEffect(this.skill),1);
               }
               _loc3_.autoFlop = false;
               _loc3_.start();
            }
            else if(Boolean(this.buff) && Boolean(SkillAndBuffXMLManager.hasBuff(this.buff)) && SkillAndBuffXMLManager.indexBuffHitTipEffect(this.buff) != "")
            {
               if(this._isUp)
               {
                  _loc3_ = new BaseActionForIgnoreAnimationToRole(this._uid,SkillAndBuffXMLManager.indexBuffHitTipEffect(this.buff),1);
               }
               else
               {
                  _loc3_ = new BaseActionForIgnoreAnimationToRole(this._uid,SkillAndBuffXMLManager.indexBuffHitTipEffect(this.buff),1);
               }
               _loc3_.autoFlop = false;
               _loc3_.start();
            }
            this._rageList.length = 0;
         }
         this.dispatchCompleteEvent();
      }
   }
}

