package spirit.view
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
   
   public class SpiritSkillSlot extends UISprite
   {
      
      public static var LOCK:int = 1;
      
      public static var CLOSE:int = 2;
      
      public var icon:Icon;
      
      public var bj:UISkin;
      
      public var overbg:UISkin;
      
      public var _skill:SpiritNatureSkillData;
      
      private var petSkillTip:SpiritPetSkillToolTip;
      
      private var _isNature:Boolean;
      
      public function SpiritSkillSlot(param1:UISkin = null, param2:Boolean = false)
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
         this.petSkillTip && this.petSkillTip.parent && this.petSkillTip.parent.removeChild(this.petSkillTip);
      }
      
      private function rollOverHandler(param1:MouseEvent) : void
      {
         this.overbg.parent || addChild(this.overbg);
         var _loc2_:SpiritSkillSlot = param1.currentTarget as SpiritSkillSlot;
         if(!this._skill || this._skill.lv == 0)
         {
            return;
         }
         this.petSkillTip = this.petSkillTip || new SpiritPetSkillToolTip();
         this.petSkillTip.isNature = this._isNature;
         var _loc3_:Point = this.getPoint(this,new Point(this.x + this.width,this.y));
         this.petSkillTip.x = _loc3_.x;
         this.petSkillTip.y = _loc3_.y;
         this.petSkillTip.show(this._skill);
         this.petSkillTip.parent || Core.stg.addChild(this.petSkillTip);
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.petSkillTip && this.petSkillTip.parent && this.petSkillTip.parent.removeChild(this.petSkillTip);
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

