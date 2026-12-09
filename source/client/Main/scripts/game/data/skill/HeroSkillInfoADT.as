package game.data.skill
{
   import game.data.group.HeroDataUtil;
   
   public class HeroSkillInfoADT
   {
      
      private var _htid:uint;
      
      private var _nomalSkill:SkillInfoADT;
      
      private var _killSkill:SkillInfoADT;
      
      public function HeroSkillInfoADT()
      {
         super();
      }
      
      public function get htid() : uint
      {
         return this._htid;
      }
      
      public function set htid(param1:uint) : void
      {
         this._htid = param1;
         if(this._htid != 0)
         {
            this._nomalSkill = HeroDataUtil.indexHeroNormalSkillInfoADT(this._htid);
            this._killSkill = HeroDataUtil.indexHeroKillSkillInfoADT(this._htid);
         }
      }
      
      public function get nomalSkill() : SkillInfoADT
      {
         return this._nomalSkill;
      }
      
      public function get killSkill() : SkillInfoADT
      {
         return this._killSkill;
      }
   }
}

