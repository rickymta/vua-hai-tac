package spirit.mvc.mc
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.spirit.SpiritNatureSkillData;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import mmo.Core;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import util.Globalization;
   
   public class SkillSlot extends UISprite
   {
      
      public static var LOCK:int = 1;
      
      public static var CLOSE:int = 2;
      
      public var icon:Icon;
      
      public var bj:UISkin;
      
      public var overbg:UISkin;
      
      public var _skill:SpiritNatureSkillData;
      
      private var spiritSkillTip:SpiritSkillToolTip;
      
      private var _isNature:Boolean;
      
      public function SkillSlot(param1:UISkin = null, param2:Boolean = false)
      {
         super();
         this._isNature = param2;
         var _loc3_:UISkin = param1 ? param1 : UIManager.getUISkin("pet_skill_bg");
         addChild(_loc3_);
         this.icon = new Icon();
         this.icon.setMask(28,28,1,1);
         addChild(this.icon);
         this.overbg = UIManager.getUISkin("text_bg_4_select");
         this.overbg.setSize(30,30);
      }
      
      private function rollOutHandler(param1:MouseEvent) : void
      {
         this.overbg.parent && removeChild(this.overbg);
         this.spiritSkillTip && this.spiritSkillTip.parent && this.spiritSkillTip.parent.removeChild(this.spiritSkillTip);
      }
      
      private function rollOverHandler(param1:MouseEvent) : void
      {
         this.overbg.parent || addChild(this.overbg);
         var _loc2_:SkillSlot = param1.currentTarget as SkillSlot;
         if(!this._skill || this._skill.lv == 0)
         {
            return;
         }
         this.spiritSkillTip = this.spiritSkillTip || new SpiritSkillToolTip();
         this.spiritSkillTip.isNature = this._isNature;
         var _loc3_:Point = this.getPoint(this,new Point(this.x + this.width,this.y));
         this.spiritSkillTip.x = _loc3_.x;
         this.spiritSkillTip.y = _loc3_.y;
         this.spiritSkillTip.show(this._skill);
         this.spiritSkillTip.parent || Core.stg.addChild(this.spiritSkillTip);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.spiritSkillTip && this.spiritSkillTip.parent && this.spiritSkillTip.parent.removeChild(this.spiritSkillTip);
      }
      
      public function getPoint(param1:Sprite, param2:Point) : Point
      {
         return param1.parent.localToGlobal(param2);
      }
      
      public function setData(param1:SpiritNatureSkillData) : void
      {
         this.icon.clear();
         this._skill = null;
         if(!param1)
         {
            return;
         }
         if(param1.lv == 0)
         {
            return;
         }
         this._skill = param1;
         this.icon.setData(UrlManager.getPetSkillImgUrl(param1.icon));
         this.setState();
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
            unSetToolTip();
         }
      }
   }
}

