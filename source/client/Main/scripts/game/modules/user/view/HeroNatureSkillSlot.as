package game.modules.user.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import mmo.Core;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import util.Globalization;
   
   public class HeroNatureSkillSlot extends UISprite
   {
      
      public static var LOCK:int = 1;
      
      public static var CLOSE:int = 2;
      
      public var icon:Icon;
      
      public var bj:UISkin;
      
      public var overbg:UISkin;
      
      public var _skill:HeroNatureSkillData;
      
      private var heroSkillTip:HeroNatureSkillToolTip;
      
      private var _isNature:Boolean;
      
      private var _isShow:Boolean;
      
      public function HeroNatureSkillSlot(param1:UISkin = null)
      {
         super();
         this._isNature = true;
         var _loc2_:UISkin = param1 ? param1 : UIManager.getUISkin("pet_natureSkill_bg");
         addChild(_loc2_);
         this.icon = new Icon();
         this.icon.setMask(28,28,1,1);
         addChild(this.icon);
         this.overbg = UIManager.getUISkin("text_bg_4_select");
         this.overbg.setSize(30,30);
      }
      
      private function rollOutHandler(param1:MouseEvent) : void
      {
         this.overbg.parent && removeChild(this.overbg);
         this.heroSkillTip && this.heroSkillTip.parent && this.heroSkillTip.parent.removeChild(this.heroSkillTip);
      }
      
      private function rollOverHandler(param1:MouseEvent) : void
      {
         this.overbg.parent || addChild(this.overbg);
         var _loc2_:HeroNatureSkillSlot = param1.currentTarget as HeroNatureSkillSlot;
         if(!this._skill || this._skill.lv == 0)
         {
            return;
         }
         this.heroSkillTip = this.heroSkillTip || new HeroNatureSkillToolTip(null,this._isShow);
         this.heroSkillTip.isNature = this._isNature;
         var _loc3_:Point = this.getPoint(this,new Point(this.x + this.width,this.y));
         this.heroSkillTip.x = _loc3_.x;
         this.heroSkillTip.y = _loc3_.y;
         this.heroSkillTip.show(this._skill);
         this.heroSkillTip.parent || Core.stg.addChild(this.heroSkillTip);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.heroSkillTip && this.heroSkillTip.parent && this.heroSkillTip.parent.removeChild(this.heroSkillTip);
      }
      
      public function getPoint(param1:Sprite, param2:Point) : Point
      {
         return param1.parent.localToGlobal(param2);
      }
      
      public function setData(param1:HeroNatureSkillData, param2:Boolean = true) : void
      {
         this.icon.clear();
         this._skill = null;
         this._isShow = param2;
         if(!param1)
         {
            return;
         }
         this._skill = param1;
         this.icon.setData(UrlManager.getheroNatureSkillImgUrl(param1.icon));
         addEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
         addEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
      }
      
      public function setState(param1:int = 0) : void
      {
         this.bj && this.bj.parent && removeChild(this.bj);
         this.bj && this.bj.dispose();
         this.bj = null;
         if(param1 == LOCK)
         {
            this.bj = UIManager.getUISkin("lock_1");
            this.bj.x = 2;
            this.bj.y = 2;
            addChild(this.bj);
            unSetToolTip();
            addEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
            addEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
            buttonMode = true;
         }
         else if(param1 == CLOSE)
         {
            buttonMode = false;
            this.bj = UIManager.getUISkin("pet_skill_close");
            addChild(this.bj);
            setToolTip(Globalization.getString("pet.68"));
            removeEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
            removeEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
         }
         else
         {
            buttonMode = true;
            addEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
            addEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
         }
      }
   }
}

